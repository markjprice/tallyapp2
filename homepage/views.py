from django.contrib.auth.decorators import login_required
from django.contrib.sessions.models import Session
from django.shortcuts import render
from django.utils import timezone

# Create your views here.

def _active_authenticated_user_count() -> int:
    """
    Approximation: count non-expired sessions that have an authenticated user id.
    This counts sessions, not unique users. One user on two devices counts twice.
    """
    now = timezone.now()
    active_sessions = Session.objects.filter(expire_date__gt=now)

    count = 0
    for s in active_sessions:
        data = s.get_decoded()
        if data.get("_auth_user_id"):
            count += 1

    return count


def home(request):
    context = {
        "active_user_count": _active_authenticated_user_count(),
    }
    return render(request, "homepage/home.html", context)
