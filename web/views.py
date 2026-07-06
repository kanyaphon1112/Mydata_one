from django.http import HttpResponse

def home(request):
    return HttpResponse("hello world")

def about(request):
    return HttpResponse("home page")

def contact(request):
    return HttpResponse("contact page")
    