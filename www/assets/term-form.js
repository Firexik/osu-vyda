const capacityHint = document.getElementById('room-capacity');
const roomSelect = capacityHint.closest('form').elements.roomCode;

function showRoomCapacity() {
    const capacity = roomSelect.selectedOptions[0]?.dataset.capacity;
    capacityHint.textContent = capacity ? `Limit učebny: ${capacity} míst` : 'Vyberte učebnu pro zobrazení limitu.';
}

roomSelect.addEventListener('change', showRoomCapacity);
showRoomCapacity();
