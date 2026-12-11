function Init() {
    document.getElementById("Graph1").style.display = "inline";
    document.getElementById("Graph2").style.display = "none";
    document.getElementById("TimesText").style.display = "inline";
    document.getElementById("PercentText").style.display = "none";
    }
function ShowPercent() {
    document.getElementById("Graph1").style.display = "none";
    document.getElementById("Graph2").style.display = "inline";
    document.getElementById("PercentText").style.display = "inline";
    document.getElementById("TimesText").style.display = "none";
  }
  function ShowTimes() {
    document.getElementById("Graph1").style.display = "inline";
    document.getElementById("Graph2").style.display = "none";
    document.getElementById("TimesText").style.display = "inline";
    document.getElementById("PercentText").style.display = "none";
  }
window.onload = Init()