    bucket = "adi-state-dev"
    key    = "multienvironment" #file name in S3 bucket for this terraform folder
    region = "us-east-1"
    dynamodb_table = "adi-locking-dev"

    #you should change the key for every terraform project
    #need not key braces, can directly give key=value pairs here