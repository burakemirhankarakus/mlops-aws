import os, json, boto3, datetime
s3 = boto3.client("s3")

def handler(event, context):
    bucket = os.environ["ARTIFACT_BUCKET"]
    feature_key = event.get("feature_key")
    ts = datetime.datetime.utcnow().strftime("%Y%m%dT%H%M%SZ")
    model = {"model_name": "demo-model", "feature_source": feature_key, "version": ts}
    key = f"models/model_{ts}.json"
    s3.put_object(Bucket=bucket, Key=key, Body=json.dumps(model).encode("utf-8"))
    return {"model_key": key}
