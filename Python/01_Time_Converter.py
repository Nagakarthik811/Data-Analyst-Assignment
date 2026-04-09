def convert_minutes(minutes):
    hours = minutes // 60
    remaining = minutes % 60

    if hours > 0 and remaining > 0:
        return f"{hours} hr{'s' if hours > 1 else ''} {remaining} minutes"
    elif hours > 0:
        return f"{hours} hr{'s' if hours > 1 else ''}"
    else:
        return f"{remaining} minutes"


# Examples
print(convert_minutes(130))  # 2 hrs 10 minutes
print(convert_minutes(110))  # 1 hr 50 minutes