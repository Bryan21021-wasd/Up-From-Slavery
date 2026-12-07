function init() {
    var fieldset = document.getElementsByTagName('input');
    }
    
 /*    
function showTone() {
var tones = document.getElementsByClassName("tone");
tones.classList.toggle("on")
}*/ 

function showTone() {
  var tones = document.getElementsByClassName("tone");
  for (var i = 0; i < tones.length; i++) {
    tones[i].classList.toggle("on");}
  }
function showPeople() {
  var person = document.getElementsByClassName("person");
  for (var i = 0; i < person.length; i++) {
    person[i].classList.toggle("on");}
  }
function showHistRefs() {
  var HistRef = document.getElementsByClassName("HistRef");
  for (var i = 0; i < HistRef.length; i++) {
    HistRef[i].classList.toggle("on");}
  }
function showProjects() {
  var project = document.getElementsByClassName("project");
  for (var i = 0; i < project.length; i++) {
    project[i].classList.toggle("on");}
  }
