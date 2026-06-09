document.addEventListener('DOMContentLoaded', function() {
    const selectedSeats = new Set();
    let ticketPrice = 0;
    const MAX_SEATS = 10;

    const ticketPriceEl = document.getElementById('ticketPrice');
    if (ticketPriceEl) {
        ticketPrice = parseFloat(ticketPriceEl.value || 0);
    }

    document.querySelectorAll('.seat.available').forEach(seat => {
        seat.addEventListener('click', function() {
            const seatNumber = this.dataset.seat;
            
            if (this.classList.contains('selected')) {
                this.classList.remove('selected');
                this.classList.add('available');
                selectedSeats.delete(seatNumber);
            } else {
                if (selectedSeats.size >= MAX_SEATS) {
                    alert('Maximum ' + MAX_SEATS + ' seats allowed');
                    return;
                }
                this.classList.remove('available');
                this.classList.add('selected');
                selectedSeats.add(seatNumber);
            }
            
            updateSummary();
        });
    });

    function updateSummary() {
        const count = selectedSeats.size;
        const total = count * ticketPrice;
        
        const selectedCountEl = document.getElementById('selectedCount');
        const selectedSeatsEl = document.getElementById('selectedSeats');
        const totalAmountEl = document.getElementById('totalAmount');
        const bookBtn = document.getElementById('bookBtn');

        if (selectedCountEl) selectedCountEl.textContent = count;
        if (selectedSeatsEl) {
            selectedSeatsEl.textContent = count > 0 ? Array.from(selectedSeats).sort().join(', ') : 'None';
        }
        if (totalAmountEl) {
            totalAmountEl.textContent = 'Rs. ' + total.toFixed(2);
        }
        
        if (bookBtn) {
            bookBtn.disabled = count === 0;
        }
    }

    const bookBtn = document.getElementById('bookBtn');
    if (bookBtn) {
        bookBtn.addEventListener('click', function() {
            if (selectedSeats.size === 0) return;
            
            const form = document.getElementById('bookingForm');
            const seatsInput = document.getElementById('seatsInput');
            if (form && seatsInput) {
                seatsInput.value = Array.from(selectedSeats).join(',');
                form.submit();
            }
        });
    }

    updateSummary();
});
