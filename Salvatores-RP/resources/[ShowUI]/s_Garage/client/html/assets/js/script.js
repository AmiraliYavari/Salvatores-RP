var vehicles = [];
var currentpage;
var isgang = false;

window.addEventListener("message", (event) => {
  switch (event.data.action) {
    case "open":
      $("body").css("display", "flex");
      vehicles = event.data.veharray;
      $("#platecar").html(vehicles[0].plate);
      $("#car_name").html(vehicles[0].label);
      $("#garagename").html(vehicles[0].garageid);
      currentpage = 1;
      isgang = false;
      $.post(
        `https://${GetParentResourceName()}/preview`,
        JSON.stringify({
          props: vehicles[0].props,
          garagename: vehicles[0].garageid,
        })
      );

      if (vehicles[0].stored) {
        $("#spawnbtc").removeClass("disable").prop("disabled", false);
        $(".impounddisable").css("visibility", "hidden").prop("disabled", true);
      } else {
        $("#spawnbtc").addClass("disable").prop("disabled", true);
        $(".impounddisable").css("visibility", "visible").prop("disabled", true);
      }
      let tedadimpound = 0;
      vehicles.forEach((carimpound) => {
        if (!carimpound.stored) {
          tedadimpound++;
        }
      });
      if (tedadimpound > 0) {
        $("#mashinhayedakhelimpound").text(tedadimpound);
        $("#kolemashinhsdsadasd").css("visibility", "visible");
      } else {
        $("#kolemashinhsdsadasd").css("visibility", "hidden");
      }

      if (vehicles[0].specialgarage) {
        $("#kalamedakhel").text("All Cars In This Garage");
      } else {
        $("#kalamedakhel").text("All Your Cars");
      }

      $("#tedadkolemashinha").text(vehicles.length);

      break;
    case "open2":
      $("body").css("display", "flex");
      vehicles = event.data.veharray;
      $("#platecar").html(vehicles[0].plate);
      $("#car_name").html(vehicles[0].label);
      $("#garagename").html(vehicles[0].garageid);
      currentpage = 1;
      isgang = true;
      $.post(
        `https://${GetParentResourceName()}/previewgang`,
        JSON.stringify({
          props: vehicles[0].props,
          spawncoords: vehicles[0].garageid,
        })
      );
      if (vehicles[0].stored) {
        $("#spawnbtc").removeClass("disable").prop("disabled", false);
        $(".impounddisable").css("visibility", "hidden").prop("disabled", true);
      } else {
        $("#spawnbtc").addClass("disable").prop("disabled", true);
        $(".impounddisable").css("visibility", "visible").prop("disabled", true);
      }
      let tedadimpound2 = 0;
      vehicles.forEach((carimpound) => {
        if (!carimpound.stored) {
          tedadimpound2++;
        }
      });
      if (tedadimpound2 > 0) {
        $("#mashinhayedakhelimpound").text(tedadimpound2);
        $("#kolemashinhsdsadasd").css("visibility", "visible");
      } else {
        $("#kolemashinhsdsadasd").css("visibility", "hidden");
      }

      if (vehicles[0].specialgarage) {
        $("#kalamedakhel").text("All Cars In This Garage");
      } else {
        $("#kalamedakhel").text("All Your Cars");
      }

      $("#tedadkolemashinha").text(vehicles.length);
      break;
    case "maxspeed":
      $("span.speeds").text(event.data.speed.toFixed(0) + " KM/H");
      setProgress(event.data.speed.toFixed(0), ".maxspeed");
      break;
    case "health":
      $("span.healths").text((event.data.health / 10).toFixed(0) + "%");
      setProgress(event.data.health.toFixed(0), ".health");
      break;
    case "fuel":
      $("span.savings").text(event.data.fuel.toFixed(0) + "%");
      setProgress(event.data.fuel.toFixed(0), ".fuel");
      break;
  }
});

function setProgress(percent, element) {
  $(element).width(percent + "%");
}

function left() {
  if (currentpage === 1) {
    currentpage = vehicles.length;
  } else {
    currentpage--;
  }

  $("#main").attr("data-page", currentpage);
  if (vehicles[currentpage - 1].props) {
    ata1();
  } else {
    ata2();
  }
}

function right() {
  if (currentpage === vehicles.length) {
    currentpage = 1;
  } else {
    currentpage++;
    if (currentpage > vehicles.length) {
      currentpage = vehicles.length;
    }
  }

  $("#main").attr("data-page", currentpage);
  if (vehicles[currentpage - 1].props) {
    ata1();
  } else {
    ata2();
  }
}

function closebtn() {
  $.post(`https://${GetParentResourceName()}/closemenu`);
  $("body").css("display", "none");
}

function spawnbtn() {
  if (isgang) {
    $.post(
      `https://${GetParentResourceName()}/spawngang`,
      JSON.stringify({
        props: vehicles[currentpage - 1].props,
        spawncoords: vehicles[currentpage - 1].garageid,
      })
    );
    $("body").css("display", "none");
  } else {
    $.post(
      `https://${GetParentResourceName()}/spawn`,
      JSON.stringify({
        props: vehicles[currentpage - 1].props,
        garagename: vehicles[currentpage - 1].garageid,
      })
    );
    $("body").css("display", "none");
  }
}

function ata1() {
  if (isgang) {
    $.post(
      `https://${GetParentResourceName()}/previewgang`,
      JSON.stringify({
        props: vehicles[currentpage - 1].props,
        spawncoords: vehicles[currentpage - 1].garageid,
      })
    );
    $("#platecar").html(vehicles[currentpage - 1].plate);
    $("#car_name").html(vehicles[currentpage - 1].label);
    $("#garagename").html(vehicles[currentpage - 1].garageid);
    if (vehicles[currentpage - 1].stored) {
      $("#spawnbtc").removeClass("disable").prop("disabled", false);
      $(".impounddisable").css("visibility", "hidden").prop("disabled", true);
    } else {
      $("#spawnbtc").addClass("disable").prop("disabled", true);
      $(".impounddisable").css("visibility", "visible").prop("disabled", true);
    }
  } else {
    $.post(
      `https://${GetParentResourceName()}/preview`,
      JSON.stringify({
        props: vehicles[currentpage - 1].props,
        garagename: vehicles[currentpage - 1].garageid,
      })
    );
    $("#platecar").html(vehicles[currentpage - 1].plate);
    $("#car_name").html(vehicles[currentpage - 1].label);
    $("#garagename").html(vehicles[currentpage - 1].garageid);
    if (vehicles[currentpage - 1].stored) {
      $("#spawnbtc").removeClass("disable").prop("disabled", false);
      $(".impounddisable").css("visibility", "hidden").prop("disabled", true);
    } else {
      $("#spawnbtc").addClass("disable").prop("disabled", true);
      $(".impounddisable").css("visibility", "visible").prop("disabled", true);
    }
  }
}

function ata2() {
  if (isgang) {
    $.post(
      `https://${GetParentResourceName()}/previewgang`,
      JSON.stringify({
        props: vehicles[0].props,
        spawncoords: vehicles[0].garageid,
      })
    );
    $("#platecar").html(vehicles[0].plate);
    $("#car_name").html(vehicles[0].label);
    $("#garagename").html(vehicles[0].garageid);
    if (vehicles[0].stored) {
      $("#spawnbtc").removeClass("disable").prop("disabled", false);
      $(".impounddisable").css("visibility", "hidden").prop("disabled", true);
    } else {
      $("#spawnbtc").addClass("disable").prop("disabled", true);
      $(".impounddisable").css("visibility", "visible").prop("disabled", false);
    }
  } else {
    $.post(
      `https://${GetParentResourceName()}/preview`,
      JSON.stringify({
        props: vehicles[0].props,
        garagename: vehicles[0].garageid,
      })
    );
    $("#platecar").html(vehicles[0].plate);
    $("#car_name").html(vehicles[0].label);
    $("#garagename").html(vehicles[0].garageid);
    if (vehicles[0].stored) {
      $("#spawnbtc").removeClass("disable").prop("disabled", false);
      $(".impounddisable").css("visibility", "hidden").prop("disabled", true);
    } else {
      $("#spawnbtc").addClass("disable").prop("disabled", true);
      $(".impounddisable").css("visibility", "visible").prop("disabled", true);
    }
  }
}

