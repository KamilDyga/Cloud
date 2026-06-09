variable "bucket_name" {
    type        = string
    description = "Name of loging bucket"
    default     = "staticpart3logging"
}

variable "tags" {
  type        = map(string)
  description = "Additional tag"
  default     = {}
}