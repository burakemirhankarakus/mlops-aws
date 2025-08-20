import os, json, boto3, datetime
s3 = boto3.client("s3")

def handler(event, context):
    bucket = os.environ["ARTIFACT_BUCKET"]
    ts = datetime.datetime.utcnow().strftime("%Y%m%dT%H%M%SZ")
    feature = {"rows": 100, "cols": 10, "created_at": ts}
    key = f"features/feature_{ts}.json"
    s3.put_object(Bucket=bucket, Key=key, Body=json.dumps(feature).encode("utf-8"))
    return {"feature_key": key}
