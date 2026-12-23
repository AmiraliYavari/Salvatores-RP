String.prototype.format = function() {
    var formatted = this;
    for (var i = 0; i < arguments.length; i++) {
        var regexp = new RegExp('\\{'+i+'\\}', 'gi');
        formatted = formatted.replace(regexp, arguments[i]);
    }
    return formatted;
};

window.addEventListener('load', function() {
	$(".label_createcharacter").html(`${translate.createcharacter}`)
	$(".label_firstname").html(`${translate.firstname}`)
	$(".label_lastname").html(`${translate.lastname}`)
	$(".label_dob").html(`${translate.dob}`)
	$(".label_male").html(`${translate.male}`)
	$(".label_female").html(`${translate.female}`)
	$(".label_register").val(`${translate.register}`)
})

$(function() {
	$.post('http://s_Loading/ready', JSON.stringify({}))

	window.addEventListener('message', function(event) {
		if (event.data.type === "enableui") {
			document.body.style.display = event.data.enable ? "block" : "none"
		}
		if (event.data.type === "clearInputs") {
			$("#firstname").val("")
			$("#lastname").val("")
		}
	})

	$(document).on('click', '#submit', function(e) {
		e.preventDefault()
			$.post('http://s_Loading/register', JSON.stringify({
				firstname: $("#firstname").val(),
				lastname: $("#lastname").val(),
				sex: $("input[type='radio'][name='sex']:checked").val(),
			}))
	})
})