Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930929;
	b=5aFLLhG4WHpEQ1nuSmCz/ADMiEVKKLbpYUuEml9+34Vf7XPfcV2cUqzi9E+VE6+Gn0DK
	 hywpya6aYZCZEzLJ1BXueHG2ANMJu71IhFhXBxMNNPqFKimB7B9QoNfqC+6LEoM9ATiah
	 0nSJWGLaooEzTO5aWctfO054c2xgfqRS7fJushTs7y02Ps396/kG91EVF2IVFsXk25gt7
	 Ma6x4MXzFmPj6HyuTL6UbSt4Q/hPVNhCoGl31Rp6eI2AGazmHjyGdVR6jjFmg0wIOg1dw
	 lBKo23EFla7bOUBl6ZfMX1Mupb80KRQxpkde6DTacvThHYrVwuT8BHC6AbYQ7LdAdTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=COyDhy95fzwg+9qEHXCSNQfMV0hw4Ya9WksPvHykLfM=;
	b=5biisfBgzjVFCBOKtrZDhI8zfkU2hSzlZuPuCLD0Ky2MWcZ5Lt6otxyzJv/J0fSMr09N
	 I4GSh5BnOhm6bIHdo68F9WJZLu67DH60DyeHMDOvJ2k43bJsl0NDCzvCFNx9I+JYY/eod
	 TTAzdvM7KuM68J0zliuXmULAqDUq6MYESpA5voYVUM2/18fQnkrC7+4bHcS+x5LZkrW5K
	 5Fpq/Gy23adsYSbJ15bDsN1RjUhaConW5Q0Mub/62ztGnxvpqRYrCjRNb9LB0K/BMkvIF
	 5hhbk84t2MnqDtJ2NgPdMjmzUF03MYJeE/2u9MeWgokBcaPbDgVFLAiZjClpDPRW3iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3jkBdwW;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACE5606A6B5
	for <linux-parisc@vger.kernel.org>; Thu, 10 Dec 2026 19:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACE5606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3jkBdwW
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad047710aso120948eaf.3
        for <linux-parisc@vger.kernel.org>; Thu, 10 Dec 2026 11:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930927; x=1797535727; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COyDhy95fzwg+9qEHXCSNQfMV0hw4Ya9WksPvHykLfM=;
        b=q3jkBdwWGW7J0q52q4ReWXwrWhROgHbTQxpGVCPrMWQoGECUtKYafreVTjCHu7JR6b
         2lGZGa5vWd3WLeym4Q7d6W1GxS6B4mPmQ2B9erRvYmPEkJmCO/IAd6khyP85b1nSRMjg
         AcC99raeu2ikxkw2gewn0PU/MHry1PF96eJFq4JCBVtHIt5Tiqvc8Us6pI3vR+6UkEJZ
         3gVkGPTMoUuPnHZiG06HHAyg49xrML5RXgEYp2Y1IRKR2T3K46rKX1cppXpIC+g+B00j
         3PdaaHuDdP7s1x8EYsbnenAHo9puCJxrJ0NnVlD1VJJzhwL4oXbCEL5zrvzlgcPfOAUH
         MPhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930927; x=1797535727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=COyDhy95fzwg+9qEHXCSNQfMV0hw4Ya9WksPvHykLfM=;
        b=PiDb4p5QjtCMT6kVAUvFD0fOES4aL9dvjTf231TtGYr2yo2noXlZ1R8lP6hZN+eO3d
         6maFRHWnIO/+R7ZAfF6qMo5vOpjJDf4hxyDfvqrC5gW3xQqX5T1GP0GqYkJlDs3Jhh4M
         YzDmKTprPRQc4F3QM5X5rxlXKLBAUpB5jZ/KnvtZZtztryPq1G9i3eixHTAbl/IxyYDP
         lV3GEOhoPNTkJwfZ38v7THphNGq2LmV+7z3hLyHnxKUg48U8qd4mddUBYCU9YX0WqOFW
         46Osge9DAIKMxGBpD140qEE91Efo455eCsGrFjhm8DXOAhgtC3RiB/VG4cTK2nhGOYk3
         Mxtw==
X-Forwarded-Encrypted: i=1; AL+hErGrn4K6627cSN15XWWe8lasW1EifTvBYW/A5O1oNVkk3ls645EeGcW5E+8b7On8hvsWRh4SkalgudAg7wY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0/fvgeq8LuLyf5l6+7GNH9I339DfTs0/woKELS8vEvkm4h88O
	0eHwZtD0SRxK87sPCW7SP71cqT2gse61ut74MGhslWA+QNfBz23klOoX
X-Gm-Gg: AZFdTZdksEACd/r0/EDeEs9DM0Zy/RpihPJxx5xl6YWCR48vPoeWHaY3iV5+3eyUR8X
	NYGvyliCbfWuiBE0b4M2nyBsE2Oa/heD/7e+tuOjjccb5m92/60Tn2p4vycZGMYGjACSFfznueD
	b8+/7Vu0Outf1ppDatPnpGhoUUX8SnC1TFoSNQw2KRhwaceyQArrtdJiDJTMOyKTomk00tVYMrB
	eHgG4YgASg3BOIEXQUMeyfTbrpb+dYh4DaYPCiYb2awv6QTt3Za1SYYl9ZyMHSeC1oqtT7LOMYG
	yv1dFauGkPcobT3K7rNLA6fYeP+ZGgn3c0XHOyYIU2bWzwVpqDV7+ID+npSPh954Xl8QRZ1ZFhE
	QNgS6hnWbKQUE1iElKMcSVo/WEPTmAC4Aguz1M/Sqg4hjMUBnVWBmOjppeOM/uFIgUKEc+FZFSz
	UmOcddrb2xX7akZdjXDm9HpRMELE3muUzNKg0ViNx4CAwwWDyeXBdBAKgM6RtcGI5wbCucffBvq
	bS5LfJeNFjwQCQZZdZowY0HedhnaRDr4Rb7RTK9AUBHRqSIBzNpYiVHiJqHOoLzIIaNEdyIzWQi
	Y01EFGOtVBqngcjse5LLAWTFo/4A+nKSeNbscsPWqBHNkVivB9JOlnQZs7rBoWSA1ol1f7TWrLm
	nvUy7GohT4xpaGCtEj5vHtpSHz4U8/Qw3NxzE+w37SzPpk21dow2Witb/S3UpNIRcw0pTaV2Y29
	lPCW2PMLGXnxeHZta8mQSf/EtKxy+wk6srDbbPUKn/DTJFYOcsDrlZHGqA25+rQNlpoeh79hRD5
	O3sVu4GMr3b5QQkz3TWmaPWKQ==
X-Received: by 2002:a05:6820:a28f:20b0:6dd:9701:6305 with SMTP id 006d021491bc7-71c29beca25mr4470643eaf.65.1796930926336;
        Thu, 10 Dec 2026 11:28:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:33 -0700
Subject: [PATCH v2 3/8] serial: 8250: implement contiguous framed transmit
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-3-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

An empty 8250 transmit FIFO can take a complete short frame without
an interrupt-driven refill. Derive the runtime limit from the active
FIFO configuration and TX load size, and recheck TEMT before loading
the FIFO. Front ends opt in explicitly.

Keep ordinary TX interrupts and backup polling from consuming data or
changing RS-485 direction while the framed writer owns the transmitter.
Wait for ordinary RS-485 TX to release the line before the first guard.
If a signal interrupts that handoff, restore ordinary TX service so it
can finish releasing RTS. Keep backup polling armed and preserve IER
changes made when it services the last ordinary byte.
Serialize unregister against the writer and clear the opt-in before the
8250 slot can be reused.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c |  27 +++++--
 drivers/tty/serial/8250/8250_port.c | 151 +++++++++++++++++++++++++++++++++++-
 2 files changed, 172 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f79306d2f558..2eba25e02603 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -223,6 +223,9 @@ static void serial8250_backup_timeout(struct timer_list *t)
 
 	uart_port_lock_irqsave(&up->port, &flags);
 
+	if (up->port.framed_tx_active)
+		goto unlock;
+
 	/*
 	 * Must disable interrupts or else we risk racing with the interrupt
 	 * based handler.
@@ -243,18 +246,27 @@ static void serial8250_backup_timeout(struct timer_list *t)
 	lsr = serial_lsr_in(up);
 	if ((iir & UART_IIR_NO_INT) && (up->ier & UART_IER_THRI) &&
 	    (!kfifo_is_empty(&up->port.state->port.xmit_fifo) ||
-	     up->port.x_char) &&
+	     up->port.x_char ||
+	     (up->em485 && !up->em485->tx_stopped && !up->em485->active_timer)) &&
 	    (lsr & UART_LSR_THRE)) {
 		iir &= ~(UART_IIR_ID | UART_IIR_NO_INT);
 		iir |= UART_IIR_THRI;
 	}
 
-	if (!(iir & UART_IIR_NO_INT))
+	if (!(iir & UART_IIR_NO_INT)) {
+		unsigned int old_ier = up->ier;
+		unsigned int changed;
+
 		serial8250_tx_chars(up);
+		/* Keep TX service's IER changes when restoring the hardware mask. */
+		changed = old_ier ^ up->ier;
+		ier = (ier & ~changed) | (up->ier & changed);
+	}
 
 	if (up->port.irq)
 		serial_out(up, UART_IER, ier);
 
+unlock:
 	uart_port_unlock_irqrestore(&up->port, flags);
 
 	/* Standard timer interval plus 0.2s to keep the port running */
@@ -753,6 +765,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.irqflags     = up->port.irqflags;
 	uart->port.uartclk      = up->port.uartclk;
 	uart->port.fifosize     = up->port.fifosize;
+	uart->port.framed_tx_max = up->port.framed_tx_max;
 	uart->port.regshift     = up->port.regshift;
 	uart->port.iotype       = up->port.iotype;
 	uart->port.flags        = up->port.flags | UPF_BOOT_AUTOCONF;
@@ -941,10 +954,14 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 {
 	guard(mutex)(&serial_mutex);
 
-	if (uart->em485) {
-		guard(uart_port_lock_irqsave)(&uart->port);
-		serial8250_em485_destroy(uart);
+	/* Finish any framed message before removing its direction control. */
+	if (uart->port.state) {
+		guard(mutex)(&uart->port.state->port.mutex);
+		scoped_guard(uart_port_lock_irqsave, &uart->port)
+			uart->port.framed_tx_max = 0;
 	}
+	scoped_guard(uart_port_lock_irqsave, &uart->port)
+		serial8250_em485_destroy(uart);
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..5ea438482471 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1375,6 +1375,11 @@ static inline void __stop_tx(struct uart_8250_port *p)
 {
 	struct uart_8250_em485 *em485 = p->em485;
 
+	if (p->port.framed_tx_active) {
+		serial8250_clear_THRI(p);
+		return;
+	}
+
 	if (em485) {
 		u16 lsr = serial_lsr_in(p);
 		u64 stop_delay = 0;
@@ -1429,6 +1434,9 @@ static inline void __start_tx(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
+	if (port->framed_tx_active)
+		return;
+
 	if (up->dma && !up->dma->tx_dma(up))
 		return;
 
@@ -1536,7 +1544,8 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
+	if (port->framed_tx_active ||
+	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
 	serial8250_rpm_get_tx(up);
@@ -1686,6 +1695,11 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	struct tty_port *tport = &port->state->port;
 	int count;
 
+	if (port->framed_tx_active) {
+		serial8250_clear_THRI(up);
+		return;
+	}
+
 	if (port->x_char) {
 		uart_xchar_out(port, UART_TX);
 		return;
@@ -1908,6 +1922,128 @@ static int serial8250_tx_threshold_handle_irq(struct uart_port *port)
 	return serial8250_handle_irq(port, iir);
 }
 
+static unsigned int serial8250_frame_limit(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+
+	lockdep_assert_held_once(&port->lock);
+	if (up->dma || port->type == PORT_16C950 ||
+	    !(up->capabilities & UART_CAP_FIFO) ||
+	    !(up->fcr & UART_FCR_ENABLE_FIFO) ||
+	    (up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
+				 UART_CAP_RPM)) ||
+	    (up->bugs & UART_BUG_TXRACE) ||
+	    (up->lcr & UART_LCR_SBC))
+		return 0;
+
+	return min3(port->framed_tx_max, port->fifosize, up->tx_loadsz);
+}
+
+static int serial8250_handoff_frame_tx(struct uart_port *port, bool synced)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485 = up->em485;
+
+	lockdep_assert_held_once(&port->lock);
+	if (!serial8250_frame_limit(port))
+		return -EOPNOTSUPP;
+	if (!uart_lsr_tx_empty(serial_lsr_in(up)))
+		return -EAGAIN;
+	if (em485 && (!up->rs485_start_tx || !up->rs485_stop_tx))
+		return -EBUSY;
+	if (em485 && em485->active_timer)
+		return -EAGAIN;
+
+	if (!synced) {
+		/* Backup polling may have restored THRI after its cache was cleared. */
+		up->ier &= ~UART_IER_THRI;
+		serial_out(up, UART_IER, up->ier);
+		return 0;
+	}
+	if (em485 && !em485->tx_stopped) {
+		__stop_tx_rs485(up, 0);
+		if (em485->active_timer)
+			return -EAGAIN;
+	}
+	return 0;
+}
+
+static void serial8250_release_frame_tx(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485 = up->em485;
+
+	lockdep_assert_held_once(&port->lock);
+	if (em485 && !em485->tx_stopped && !em485->active_timer) {
+		/* The handoff was interrupted before ordinary TX released RTS. */
+		serial8250_set_THRI(up);
+		__stop_tx(up);
+	}
+}
+
+static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
+				  size_t len, ktime_t *start)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	unsigned int limit = serial8250_frame_limit(port);
+	size_t i;
+
+	if (!limit)
+		return -EOPNOTSUPP;
+	if (!len || len > limit)
+		return -EMSGSIZE;
+	if (port->x_char || !uart_lsr_tx_empty(serial_lsr_in(up)))
+		return -EBUSY;
+
+	serial_out(up, UART_TX, buf[0]);
+	*start = ktime_get();
+	for (i = 1; i < len; i++)
+		serial_out(up, UART_TX, buf[i]);
+	port->icount.tx += len;
+
+	return 0;
+}
+
+static int serial8250_prepare_frame(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485;
+
+	guard(uart_port_lock_irqsave)(port);
+	if (!serial8250_frame_limit(port))
+		return -EOPNOTSUPP;
+	em485 = up->em485;
+	if (!(port->rs485.flags & SER_RS485_ENABLED) || !em485)
+		return 0;
+	if (em485->active_timer || !em485->tx_stopped)
+		return -EBUSY;
+
+	em485->tx_stopped = false;
+	up->rs485_start_tx(up, true);
+
+	return 0;
+}
+
+static int serial8250_finish_frame(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485;
+
+	guard(uart_port_lock_irqsave)(port);
+	em485 = up->em485;
+	if (!(port->rs485.flags & SER_RS485_ENABLED) || !em485)
+		return 0;
+	if (em485->active_timer)
+		return -EBUSY;
+	if (em485->tx_stopped)
+		return 0;
+
+	up->rs485_stop_tx(up, true);
+	em485->tx_stopped = true;
+
+	return 0;
+}
+
 static unsigned int serial8250_tx_empty(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -2444,6 +2580,13 @@ void serial8250_do_shutdown(struct uart_port *port)
 
 	serial8250_clear_fifos(up);
 
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (port->framed_tx_failed && up->em485 && !up->em485->tx_stopped) {
+			up->rs485_stop_tx(up, false);
+			up->em485->tx_stopped = true;
+		}
+	}
+
 	/*
 	 * Read data port to reset things, and then unlink from
 	 * the IRQ chain.
@@ -3174,6 +3317,12 @@ static const char *serial8250_type(struct uart_port *port)
 
 static const struct uart_ops serial8250_pops = {
 	.tx_empty	= serial8250_tx_empty,
+	.frame_limit	= serial8250_frame_limit,
+	.handoff_frame_tx = serial8250_handoff_frame_tx,
+	.release_frame_tx = serial8250_release_frame_tx,
+	.write_frame	= serial8250_write_frame,
+	.prepare_frame	= serial8250_prepare_frame,
+	.finish_frame	= serial8250_finish_frame,
 	.set_mctrl	= serial8250_set_mctrl,
 	.get_mctrl	= serial8250_get_mctrl,
 	.stop_tx	= serial8250_stop_tx,

-- 
2.53.0

