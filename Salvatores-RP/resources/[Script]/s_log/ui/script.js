var JobName;
var JobGrade;

globalThis.useNuiEvent("updateJob", (name, grade) => {
    JobName = name;
    JobGrade = grade;
    document.getElementById("main-frame").src = `https://log.slvcollective.ir/faction/?job=${name}&rank=${grade}`;
})

globalThis.useNuiEvent("closeApp", () => {
    globalThis.closeApp();
})