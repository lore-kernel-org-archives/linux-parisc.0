Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930930;
	b=XoIQOS+TZ7Px6kSjzFgsAvvESJt0MJYiZuEByjLv2t/66KERXLjbFQoK+/PjBKSsatbc
	 QU3sNDUOhIoyGcSiFJCjdPjyDfAOIdqZjfLCg7KtdjP8vrGadvajdfAlCB2IAd3LxfjvW
	 VW19p3whz7oZgHdIrjDlS3IlDJWFP4vXwjnH+EkCqBEdjxJXE4MMKYUqBRTpIpTtf2rHc
	 36eLc/WhURtraC/YL3C9OkfpY/cu6U/zB1z8+2Uf5CUz9y1YAOysi7lFs6OVUJBwSYA/k
	 qG6jV95Kfa03/JvozlRq3BoRLdhGxaMeDJRYbB+3OMt1U55/vDco7ezc0bm01w7Oyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=ks2MA6np1L1o35jPMgGpj9EI1khelb+21NUlCoaYYO4kUgGdvtlXsih0LotBaNpg7JRw
	 g3ZwLLoavQqZutB4rWAQc8N34i5g0LAn0QJK2i0DGAcnvifjskgvaDld+oQbSicYpr+zT
	 NSLKKABp5IrHGNnhRn1vqYId4NQS3m8LgGs5ZHD/LtVtSqLiNb19Ai2qBxyZognBTJbSA
	 Yc5NIMT4EwxKz3OskUvxiZVC+cyVfRpEUFdAeUrEzZVTVEMpfvhe/UH1vPQBe05v0zLvd
	 dAz8skYcs3rjazUmxKC8Ex7jTrieUuzQxNpsfCtG0yhhbCg4AaIjakXuxrTwYGV+61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3CE60A2634
	for <linux-parisc@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3CE60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4b563403c7eso6191fac.1
        for <linux-parisc@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=ATM8+r3NoFS9Tut1kVI1EdOdV+wLFtTOStT68a0cpZCdztbhsyH/qfdFjipxHwOBsV
         3ixJ0mu6CsSfdBD9bqrCuz342NiY1HDtEGZxSIamYs86ju1NdxvYuWvIeF0I2UE2lyQo
         pD6aj7kHexdpHWlHTn0x/m/7vaumnmGcJrFpyPOMmW1C5AfCgiVnQn6iTlFX3qLasS8r
         OilfbpM/Uz2omzvIs79U0E7wwDQdCiDL6AW5JLpl4pA4enI4hlEytUgmMGaFvWolSyz8
         iFiLN1TetFiAyQxhTL9zQcCXW8BOAFblTtS/Dd17RMnar6VLpfF8iS7+94124QxkWBUU
         XESw==
X-Forwarded-Encrypted: i=1; AL+hErHM9fuVYUlthVIOm8GigY6iqUZJp3c0xACfniFUAZ37tfaCCmTVpiftqy2KlXjqz2y+HH2lN4H/tVAjxCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b8xBL0jSdN0z+j+1YwoUYspQ8QKWTnqRv9kKtkFyHcePPVyMu
	3Lp86pFRxL3q/SXfYUKZlPebHEsEWre+6QDR7GWLPJSmkwYgL41O9uIF
X-Gm-Gg: AZFdTZeDlNxhSz9h8iM5SWbzI9/XTJAJF0Q++a89PqTiVlILOVZEGPRdNjMworeUp0t
	po5VHhSny71AqPXAYZMBUkyIVRUpfRna9MoVDxBlnjzA9/cbFAd0kQPpYKZiC4lOWeJRmAeVxGW
	FbLrBiRjmttMk5NZdRy+/i/C8IDnr1dQLA5iRGe0LkqQ5B5qeOytR6RhZGzAor5EGT5WFpDHBY7
	j21G3RBrB7/gYlnZ13fX3gYQNTZpnkTdTOdI//paoeKwQqS+UGOUTQHH90Ab//Gjw4BM+/9kJzq
	eR9ewbv2WzfKQ8yHALoUakPcWoVnpITrloJ0a5sZiBMxO1kxwmp97dlCRTe8+BP9oOpYiorvSNS
	bzZRSNwNTYJumaXm5+JV86WMe6q79d2eOqtJuv3C96IQGeN4ZauGy2DeIUVc/ZTC5bbUnj0rQ29
	daSLDc3LApDJh7FyKjLATJOvcAUeJ/zESC8D0d+PHjV6v7CF1Ou+GghNByWlKq2srMJmUsmGE1I
	tKhGu8xL+jFLT6+WHcieD/5MX8GFd0Qy+unPKA4iavWNwfaoJ91euKBb2d6ghET7nqg22PpBJpE
	SqVUkhQ5cQMVa0NY+N9EcWOn12Ni2A4nBu8tSgg9ABOfqT08tHx9Hs6eGKzvL2FWR22A3mHCYGK
	OcoEs5X/cCXLrMi4tiwI+INuKxV36dlfnLANYk8sY4s57mEOZarxX1lg57KWk9wrYCZmKxJgP3A
	4/9+LQKp8IW8HYUIqc+fwCgoJrB1wVR6y7B4Z7HvvRpC54hzfcdjpxcMst6rFqfpTka5qm75A2a
	ovlqQ==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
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

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

