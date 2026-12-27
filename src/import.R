#Ce script importe les données PISA depuis S3


bucket_name <- "s3://tlegoff/"
file_path <- "diffusion/projet-stat-groupe30/database/stu_qqq.rds"

fdata <- readRDS(url("https://minio.lab.sspcloud.fr/mathieu18/diffusion/projet/input/fdata.rds"))


PISA_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)


if (!bucket_exists(bucket = bucket_name, region = "")) {
  stop("Bucket not found or not accessible: ", bucket_name)
}

if (!object_exists(object = file_path, bucket = bucket_name, region = "")) {
  stop("Object not found in bucket: ", file_path)
}






