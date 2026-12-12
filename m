Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069902;
	b=j4COf1QyZOKfgG/Sufx5pQl/uPXvFMOhVfUvEvlBuGhNJzs7eiyf9C5DeJag1isUG2hI
	 5LjAKyHuw9lvTUp+IlbpWyUoqLMapmMwoQJ9aeh9MO6KGB6flXfqVenTZyrvp7GXvajya
	 ShWrKW6TZ699U2tQMTyo34AFiaunD7RbdOAxRYFFChZvmQ+qkDtoc5krApj0FgmPBdUij
	 2WdOfrKK4QJiRbVzjY0YmpFJV2aJI+KNdbMr1whljGhD+bM+DmhuG5dWHlU0LHQ99QAcR
	 BqIwG/vrTawOCv56O7k3T9zmtqfQQ3GqXDYZu83QTHObEGjMyBknFyICvXqLpSh5EBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
	b=YOpuVzujt029cs332z5P4LGRTxyfm/9fsCjjDOKYdLWkgCeQDqiGPw0Z88gVbxxPwRF+
	 B3mQu1t6mevQjOUgMwiTyryX4nx4+W1mhZmYWK0ntwtrr35vrM2NUnNzrIa96Jpc1eryG
	 8BLNXRC5rVbkuY+/6y3Y9WZiCe9fpICGnBMAG/1oT83y2Ej+aJplsfXqK6hHabO2wc263
	 +x1e+mGPWvZtWQKKUTXP5zVUJle0rD7rFIVbbdUrwnBLhT35bZZqV7ENsuZJeerAR+EoH
	 xV8ySOcCr/utTGK/7DZUDvHJfeMDsD9LHExT49odFfeNrVfWqKsGZVWtqfUHMPqZYBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bT/iR4rg";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDAE606A329
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDAE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT/iR4rg
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so615716eec.0
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069902; x=1797674702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=bT/iR4rgJWIA+lk7n7VrqJFnyhdHDAwlFJC6BwFBcPHi7K9IeBvJKpw05M+BMGpYMW
         oSq/I48ZXmKcbvcSCJ6tkIOeokKQeZzCozObdiWifZXxmZgaDwy9RzeSQdkqsel+lhMr
         UyKKS9zq3/yXUR1jN1x3++Y7Ob7mu5QBptJ5PH81tYxN4ht2uE8gb67DNhsZqsT3WQvQ
         aiJIgoorxOQd7z6Jt23v//XhKcl8pnoow0C0m/cxW7dezos8//yjtCMI/1tmeyyharCJ
         QjWyp563p9SJDzmqkZMgSrIdJwYK96nyI5LPraWfDxFtPjomh2w6mfRtNlAfsEMBUwUO
         +1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069902; x=1797674702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=gde293h+nmkbZqfUGwFvYrlxdrRvPotu2Qsdgb+12OiEhmMsZ3DXtNmG0yVIxZF5my
         N/FUvQZrPqJL1FOX05uPULwovbK/sRYg7m69Hy2czErDxteKCiFcsBBQ9iUf2n8nI8gj
         E4Ow9qypfHNUQ+lgQy9wfNvK6FTAM8cyXp7ilIdd88PZfDyICSpmmWe56OVhjGuaieon
         iFB7Tkagyk2mxkPh1VnvR1rCHQk/El+TzVAFg5xJdJfcftah6t1D+RUyFbUSdU6CRk1f
         MWw36aed1oUKM+c/Bf0tJdWW/1YNiUMWR3frVv/73IJH7tONYspOF1w8yf2Snmcqx6m2
         G10g==
X-Forwarded-Encrypted: i=1; AL+hErF7r6qegUKgo8/yngjfAydJ6uXFJdUXkeR47vOEVkwdlpEnhLi4Ou+bw9Kn1V9Dve4ieLA4BmJbvscj8CI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ohH8Fyi8b8qDZik33cvMeM7W3SD/Ny53tpM5YCzj/XjakFIo0
	gtIJ8oDulBpOis/fjzlL8+64EwetgNXuoCIXmbsglHfggF1SnCxaqSNo
X-Gm-Gg: AZFdTZeYWMu+5Uapvbh14cJ03HC19vnFzu6k8BWuEr/7Nb+zKexctkTYupi38Tp5jQv
	aXhEZB/mRHWTBsiSiArLe7FVprP1elzGh9PzsnaQGZkGSbGIt9goSmK8X+B9V4N5QFNSlogPq6O
	OT8WQ6BwoBHd7ircU8lWBXY+j7ZLua6HPE3oEXfV7SzGS34zt3u0QhVDPHRVZHsU5Ac5y6oqq9m
	qFK7lY6DIwmKuYHOjYj/l7HCx9IVngGXJXR4emglUKfGLiRHoEoj5aIEiTh1mArABstraQ7yYFI
	Dn/EN7cHTXpydm6Zu8v7wQijRvyd0sIQwx5oqd7yKREGqtV8c2vdRDRIkxM2kgoxhYtwY732ih7
	Tx0ki0lYWidWQ8W8BJtD9zDCNY9FT0bhGivdFDXo0LNDsHp2fXHSTUeAwB7ctaNu6ufk1l8Ms1g
	thNu9QPfSCIe2ovukSaBjXOCrAe3KEzupxk6vitsdlP0u5mItFw0kEXbIBUPhqOpYaLDjXoaZPd
	3Q7NMqSFLH1SW3Hwx/0ufAwrILgKreRQHwPYQufR+1t/9uHHhtIY0H4Air+MrQj6zLfarG/36Aq
	bXnew0N5UnFdhy9ZcBF8scSRYzP/uGzK+gwVAkSfpSYn/aKWhVZnrXyr8Qd1081x1ZsXfClSGsn
	vTznCfOHV/55uUNzV9szDbAMa/1ZA4Paa4LlRHlH6fskAzttG4w38Ohehl2ggkJCkNHQUxsRaN3
	SWV3gJTspESTYAC1QFSHS2
X-Received: by 2002:a05:701b:424c:20b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b62538f03fmr313242c88.36.1797069901511;
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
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
Subject: [PATCH 12/30] ALSA: es1688: remove gameport support
Date: Sat, 12 Dec 2026 02:02:17 -0800
Message-ID: <20261212100235.42454-13-enelsonmoore@gmail.com>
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
it from the es1688 sound driver. The meaning of the bit in register 0x40
is a guess, but very likely to be correct given that it is the only bit
set.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es1688/es1688_lib.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/isa/es1688/es1688_lib.c b/sound/isa/es1688/es1688_lib.c
index 59987dbc9ae9..a63ec0282e20 100644
--- a/sound/isa/es1688/es1688_lib.c
+++ b/sound/isa/es1688/es1688_lib.c
@@ -170,9 +170,9 @@ static int snd_es1688_probe(struct snd_es1688 *chip)
 		snd_es1688_write(chip, 0xb2, 0x00);	/* disable DMA */
 	}
 
-	/* enable joystick, but disable OPL3 */
+	/* disable joystick and OPL3 */
 	scoped_guard(spinlock_irqsave, &chip->mixer_lock) {
-		snd_es1688_mixer_write(chip, 0x40, 0x01);
+		snd_es1688_mixer_write(chip, 0x40, 0x00);
 	}
 
 	return 0;
@@ -183,8 +183,8 @@ static int snd_es1688_init(struct snd_es1688 * chip, int enable)
 	static const int irqs[16] = {-1, -1, 0, -1, -1, 1, -1, 2, -1, 0, 3, -1, -1, -1, -1, -1};
 	int cfg, irq_bits, dma, dma_bits, tmp, tmp1;
 
-	/* ok.. setup MPU-401 port and joystick and OPL3 */
-	cfg = 0x01;		/* enable joystick, but disable OPL3 */
+	/* ok.. setup MPU-401 port and OPL3 */
+	cfg = 0x00;		/* disable joystick and OPL3 */
 	if (enable && chip->mpu_port >= 0x300 && chip->mpu_irq > 0 && chip->hardware != ES1688_HW_688) {
 		tmp = (chip->mpu_port & 0x0f0) >> 4;
 		if (tmp <= 3) {
-- 
2.43.0

