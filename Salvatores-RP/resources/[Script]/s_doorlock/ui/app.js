function fetch(event, data) {
  return $.post(
    "https://s_doorlock/" + event,
    JSON.stringify(data),
  ).promise();
}

function TriggerCallback(event, data) {
  data.trigger = event;
  return $.post(
    "https://s_doorlock/TriggerCallback",
    JSON.stringify(data),
  ).promise();
}

let app = new Vue({
  el: "#app",
  data() {
    return {
      visible: true,
      modals: [],
      currentModal: null,
      translations: [],
      door: false,
      doorsPanel: {
        visible: false,
        doors: {
          ["342"]: {
            name: "Puerta de la casa",
            type: "normal",
            state: 1,
          },
        },
      },
      search: {
        value: "",
      },
      creation: {
        visible: false,
        name: "",
        distance: 1.5,
        autolock: 0,
        double: false,
        locked: false,
        lockpick: false,
        automatic: false,
        passcode: "",
        passcodeInput: "",
        group: {
          enabled: false,
          name: "",
          grade: 0,
        },
        player: {
          enabled: false,
          identifier: "",
        },
        groups: [],
        players: [],
      },
    };
  },

  methods: {
    togglePanelMenu: function (state) {
      if (state) {
        fetch("getDoors", {}).then((data) => {
          this.doorsPanel.doors = data;
          this.doorsPanel.visible = true;
        });
      } else {
        this.doorsPanel.visible = false;
        fetch("closeMenu").then((data) => {});
      }
    },

    editDoor: function (id) {
      id = parseInt(id);
    },

    markPosition: function (id) {
      id = parseInt(id);
      fetch("markPosition", { id: id }).then((data) => {});
    },

    deleteDoor: function (id) {
      id = parseInt(id);
      TriggerCallback("s_doorlock:server:deleteDoor", { doorID: id }).then(
        (data) => {},
      );
      this.$delete(this.doorsPanel.doors, id);
    },

    createDoor: function () {
      this.creation.visible = true;
    },

    addGroup: function (type) {
      if (type == "group") {
        const name = this.creation.group.name;
        const grade = this.creation.group.grade;
        if (!name) return;

        if (this.creation.groups.find((item) => item.name == name)) {
          return;
        }

        this.creation.groups.push({
          name: name,
          grade: grade,
        });
      } else if (type == "player") {
        let identifier = this.creation.player.identifier;
        if (!identifier) return;

        TriggerCallback("s_doorlock:server:getPlayerIdentifier", {
          playerTarget: identifier,
        }).then((data) => {
          if (data) {
            identifier = data;
            if (
              app.creation.players.find((item) => item.identifier == identifier)
            ) {
              return;
            }

            app.creation.players.push({
              identifier: identifier,
            });
          }
        });
      }
    },

    removeGroup: function (name, type) {
      if (type == "group") {
        const index = this.creation.groups.findIndex(
          (item) => item.name == name,
        );
        if (index == -1) return;
        this.creation.groups.splice(index, 1);
      } else if (type == "player") {
        const index = this.creation.players.findIndex(
          (item) => item.identifier == name,
        );
        if (index == -1) return;
        this.creation.players.splice(index, 1);
      }
    },

    isMatchingSearch(item) {
      if (!this.search.value) return true;
      const searchTerm = this.search.value.toLowerCase();
      const nameMatch = item.name.toLowerCase().includes(searchTerm);
      const idMatch = String(item.id).toLowerCase().includes(searchTerm);
      return nameMatch || idMatch;
    },

    closeModal: function () {
      this.creation.visible = false;
    },

    saveDoor: function () {
      if (!this.creation.name || this.creation.name == "") {
        return;
      }

      this.creation.visible = false;
      fetch("createDoor", {
        name: this.creation.name,
        distance: this.creation.distance,
        autolock: this.creation.autolock,
        locked: this.creation.locked,
        lockpick: this.creation.lockpick,
        automatic: this.creation.automatic,
        passcode: this.creation.passcodeInput,
        groups: this.creation.groups,
        double: this.creation.double,
        players: this.creation.players,
      }).then((data) => {});

      this.doorsPanel.visible = false;
      fetch("closeMenu").then((data) => {});
    },
  },
});

$(function () {
  window.addEventListener("message", function (event) {
    var item = event.data;
    if (item.action == "playSound") {
      playAudio(item);
    } else if (item.action == "openMenu") {
      app.togglePanelMenu(item.state);
    }
  });
});

function playAudio(data) {
  let soundId = data.sound;
  let volume = data.volume || 0.2;

  const sound = new Audio("sounds/" + soundId + ".ogg");
  sound.volume = volume;
  sound.play();
}

$(document).on("keydown", this.handleKeydown);

function handleKeydown(e) {
  switch (e.keyCode) {
    case 27:
      app.togglePanelMenu(false);
      app.closeModal();
      break;
  }
}

$(document).ready(() => {
  fetch("getTraslations", {}).then((data) => {
    app.translations = data.translations;
  });
});

// app.createDoor();
