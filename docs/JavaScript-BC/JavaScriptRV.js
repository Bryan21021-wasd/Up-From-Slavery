function init() {
    var fieldset = document.getElementsByTagName('input');
    }
function showTone() {
var tones = document.getElementsByClassName("tone");
tones.classList.toggle("on")
}
function showPeople() {
var people = document.getElementsByClassName("person");
people.classList.toggle("on")
}
function showHistRefs() {
var HistRefs = document.getElementsByClassName("HistRef");
HistRefs.classList.toggle("on")
}
function showProjects() {
var projects = document.getElementsByClassName("project");
projects.classList.toggle("on")
}
window.onload = init;