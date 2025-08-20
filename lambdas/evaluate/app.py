import os, json, boto3, datetime, random
s3 = boto3.client("s3")

def handler(event, context):
    bucket = os.environ["ARTIFACT_BUCKET"]
    model_key = event.get("model_key")
    ts = datetime.datetime.utcnow().strftime("%Y%m%dT%H%M%SZ")
    accuracy = round(random.uniform(0.70, 0.95), 3)  # 0.70–0.95 arası sahte metrik
    metric = {"model_key": model_key, "accuracy": accuracy, "threshold": 0.80, "time": ts}
    key = f"metrics/metric_{ts}.json"
    s3.put_object(Bucket=bucket, Key=key, Body=json.dumps(metric).encode("utf-8"))
    return {"metric_key": key, "accuracy": accuracy, "threshold": 0.80}
