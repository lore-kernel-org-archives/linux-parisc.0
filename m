Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069909;
	b=BCt0p7qmcmHpeUPqVDyoM5cXjNCTOBrPJVo3VyEjHBSjAEvuez5LkyPX+3ErKY+8nIH4
	 vFJ+RA5RX+JwjRSxJAE6ce9afkSLP5neTLx+rxol8DuAHjNQChLH9biTgWl1hl/IVQag0
	 WQ3qhtgMEskcyAXDk54mvSLX6os7/8K3MUsAt8U+jVbpXaolti1d88Yq4beNcYSx15Cro
	 X61Oa5xPxdEvGzkJ15ZrwarHN4BXq4UUbMsUnLFdYEE39Jr0Dm66C2/gCZjt/Sk3KrVKk
	 RPqsJgPdNgFwi/Xdp6AN4/5fdtvEuerGCdo6ltU3/ypUgvCjYG1l4lwZLcn6Pdkqjtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
	b=sfb40pDGY87eE7BFAFhz4L8iIflzlfuYI5AyVdIcq8cB3qAsn7Dx6o7mjsQf2nS3vQT+
	 M5YXJ6DiWCwfAeFMnh3+KZb2AqZ4Ly5jzW2hA3B6vR0jEhbReHZnPJ/ZQtZzbHdZHaVvw
	 GqO41RPNRaa94eLh35G01UcQNSW/06z8NkV+vKz9LniR8q0CCH47Gr6Avjgfs8pc7/Ofj
	 076Zb+k7p6P6f8uoCx9v49bDCcJ+IhBzZiFNuJNQ3DVw4dpmR5N7/UU+gRbP4z/mGDPhq
	 VdGS5i3UP9CYZoECzbM/GniUvqkHZqAYlUXodOYE2O1w6QFN5qk4Y+kZVWqOjAaCvlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQZFQuX;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3B5606A32C
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3B5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQZFQuX
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so267976c88.0
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069909; x=1797674709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=xZQZFQuXuw0rkl+FbtBhNxay00cRcyKMwPKj9eqwDfDP4GLGv7bR7R7xJN5xtU86GB
         bFLxa0b1PGu3oK9VdCPYgDcYkxnYbh1iYRT3teEJG8l5AwX8qkSdvjHCflG1C4Uye4du
         mZJPrTmhkSbK9WrZ7SAQgdgvuag8ngJ32sQhFwZgBTy7O4AQ39wX3Q1vuQSkHOG6XMvt
         0PiC1iibDFfsdjmp/6Aquvwy3JynRVw10hAU06C+6MTcC2G58tnK41xYWAEWUwmQRBPt
         CY9FqvgNYetBO6aCxOswcLnwxEGIDH4cakEXsLMiKuvQPHyvGpSH1d0SiVjpIlOiI8Iq
         iHzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069909; x=1797674709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=LOFmDfDfKzyfd8va59tvi7LARAtAN+iCbThNSUM5JJOmkyZlTV+Vlm7Uaw58N8YasK
         A8VR6cMcBNk43rHA2eAyb5yBPDR5K2Ej39ftpKSG0zQvlobKQNF8BmdEmChlEReURFx0
         A0H82aht+y3cKRvaXuDipIbuPh4QHwKmnAhdaY2ugW11un4IAwfHc5Xb8lRwrnFqnaZz
         aiyi0Y22XawdN7im3ztphyFp4CFaWnf19vbQTDJ5/bNt9zzIXeYMTIqPRa2P6Uraeb/K
         5NE8DJcnxG/GQaPdfBAQ9xu6RJJE/m4wYAt6uvz9Cpr1gfPcEI0rFdGKvI7ICpx43weM
         j8Cw==
X-Forwarded-Encrypted: i=1; AL+hErEmE5c1gDSObhDD73SerSjYr1kGv69G4c7uK6nRH9hsTxDSpXflDMMIsal1DWuORc7flMg2rjKhKXFqm9E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ATyJ0Wrw8KNSJgDQLp+yL31sxyYLgsFyT0LiQgcqqi/qj+gqY
	vA73XBJSMIErBFsmLc8F/4SjRNRdEQ8bk0fwwYiYNrE1fxqFpRphpBg8
X-Gm-Gg: AZFdTZcBevbje+dJ8fHlfGhgNqSWA2ZEy3UxnDAwUmx5DaJtEQBvuptfcsTxL2Czo7Y
	7eF86SiWgEFqdzDyT6ae8LuWiBxijihCsg4EJ2zk3O6o4BK/L+g/3VMnxLJpZj1paAgQ8rxcLvU
	R60xJvgLrDpEzT6/t0hUbrVPc0U/dDU2VIy+6i8VYVXCh6eiWYQzQygKeIhbCeNaZu/c41rlCqp
	GwoUtCvVzFL0AbiOLIMwXEDKysMZcVK6uxpnfpeYYjZuqf7r2atK7i6IsTkKFGv5cagKN2AU4XP
	Fzy06pCF/jnMq3MAdAkdzAhLRj+oscmeCtCq3nZy9bjJpqMoc52wnXab/RFOkWW6qLVV+cOohQ3
	1OwGOJn7dwVPp+Tf+/90em9X1mC0otHZ/s2lOErYlWEFPEf7N7Co1vtQ3QRA59UKqDcFeztE/5b
	Qd97qQA6NwyVSme1ASCgdG0PNJvJimA0m+oTq7EkeYgxYWMfPllun0rShrI9oo3NPHiHDAyhRa/
	I9PeeVq9vzBjh9xjBktMagFm5ygL0OccgDTJ5lsUwCJDoWMg2IcgF+wMAKraZREcFY1wNJvWZJQ
	/k+qQHfPNxajjBnM2RsUK9kETt+zY1BjaL8DZqeXKeQVTYl7GqcjUG1IH7M52Yv2MsYpQYHcwEU
	PTVJuwZxYeS1fPRsEDWXT3z5XR70GSsE1STeLbg/9OhFqBWQlUkLhtTX7f4TbzOLeEPsMatlb02
	5rNAItX9DwFNm+PmfyZS7fYdK1lCwuPjDqZdWOvEjO
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr290969c88.16.1797069908648;
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 13/30] ALSA: es18xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:18 -0800
Message-ID: <20261212100235.42454-14-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

As part of removing gameport support entirely from the kernel, remove
it from the es18xx sound driver. The value of the joystick bit in
register 0x40 is a guess based on the es1688 driver, but very likely to
be correct given that it is the only bit set in that driver,

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es18xx.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/isa/es18xx.c b/sound/isa/es18xx.c
index 3cadbf7cf238..6a891ac63ec8 100644
--- a/sound/isa/es18xx.c
+++ b/sound/isa/es18xx.c
@@ -1458,10 +1458,9 @@ static int snd_es18xx_initialize(struct snd_es18xx *chip,
 		snd_es18xx_mixer_write(chip, 0x64, 0x06);
 		if (mpu_port > 0 && mpu_port != SNDRV_AUTO_PORT) {
 			/* MPU401 share irq with audio
-			   Joystick enabled
 			   FM enabled */
 			snd_es18xx_mixer_write(chip, 0x40,
-					       0x43 | (mpu_port & 0xf0) >> 1);
+					       0x42 | (mpu_port & 0xf0) >> 1);
 		}
 		snd_es18xx_mixer_write(chip, 0x7f, ((irqmask + 1) << 1) | 0x01);
 	}
-- 
2.43.0

