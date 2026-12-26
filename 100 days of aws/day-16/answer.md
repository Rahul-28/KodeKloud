aws-client ~ ➜  aws iam list-users
{
    "Users": [
        {
            "Path": "/",
            "UserName": "kk_labs_user_384469",
            "UserId": "AIDA4LEMSYZFULONAZZXW",
            "Arn": "arn:aws:iam::848550872651:user/kk_labs_user_384469",
            "CreateDate": "2026-12-25T17:49:08Z"
        }
    ]
}

created the IAM user in UI

aws-client ~ ➜  aws iam list-users
{
    "Users": [
        {
            "Path": "/",
            "UserName": "iamuser_john",
            "UserId": "AIDA4LEMSYZFXJUASNHKL",
            "Arn": "arn:aws:iam::848550872651:user/iamuser_john",
            "CreateDate": "2026-12-26T14:00:25Z"
        },
        {
            "Path": "/",
            "UserName": "kk_labs_user_384469",
            "UserId": "AIDA4LEMSYZFULONAZZXW",
            "Arn": "arn:aws:iam::848550872651:user/kk_labs_user_384469",
            "CreateDate": "2026-12-25T17:49:08Z",
            "PasswordLastUsed": "2026-12-26T13:57:56Z"
        }
    ]
}