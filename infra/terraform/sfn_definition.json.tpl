{
  "Comment": "MLOps Mock Pipeline",
  "StartAt": "Preprocess",
  "States": {
    "Preprocess": {
      "Type": "Task",
      "Resource": "arn:aws:states:::lambda:invoke",
      "Parameters": { "FunctionName": "${preprocess_arn}", "Payload": {} },
      "ResultSelector": { "feature_key.$": "$.Payload.feature_key" },
      "Next": "Train"
    },
    "Train": {
      "Type": "Task",
      "Resource": "arn:aws:states:::lambda:invoke",
      "Parameters": { "FunctionName": "${train_arn}", "Payload.$": "$" },
      "ResultSelector": { "model_key.$": "$.Payload.model_key" },
      "Next": "Evaluate"
    },
    "Evaluate": {
      "Type": "Task",
      "Resource": "arn:aws:states:::lambda:invoke",
      "Parameters": { "FunctionName": "${evaluate_arn}", "Payload.$": "$" },
      "ResultSelector": {
        "accuracy.$": "$.Payload.accuracy",
        "threshold.$": "$.Payload.threshold",
        "metric_key.$": "$.Payload.metric_key"
      },
      "Next": "Gate"
    },
    "Gate": {
      "Type": "Choice",
      "Choices": [
        { "Variable": "$.accuracy", "NumericGreaterThanEquals": 0.6, "Next": "Approved" }
      ],
      "Default": "Rejected"
    },
    "Approved": { "Type": "Succeed" },
    "Rejected": { "Type": "Fail", "Cause": "Metric below threshold" }
  }
}