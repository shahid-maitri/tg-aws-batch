import boto3

bucket_name = "sk-batch-demo-bucket"
key="sample.txt"
filename="/tmp/sample.txt"

def download_file():
    s3 = boto3.client('s3')
    s3.download_file(bucket_name, key, filename)

def count_lines():
    with open(filename, "r") as f:
        lines = f.readlines()
    print(f"Total lines: {len(lines)}")

if __name__ == "__main__":
    download_file()
    count_lines()