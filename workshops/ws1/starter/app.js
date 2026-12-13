const checkButton = document.querySelector("#check-button");
const checkResult = document.querySelector("#check-result");

checkButton.addEventListener("click", () => {
  checkResult.textContent = "JavaScript đang hoạt động.";
});

checkButton.disabled = false;
