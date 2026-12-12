Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069997;
	b=OMyB4co9kpTi1XfwSYDixGdf84Zz0a8wo+9JZtne1SDsyN4x0vH+Jafq2jLQexaAbFZ6
	 guDRCQJnxkx8YQ41H07EyL8XPxm6DCYUwGyAuhRIGjZOVpEg4ucEH+eOaPgJYaDRwMOgJ
	 JqPm4zPqrZY9BBX61kGtqYk2+PK/05apVsEaU/80LF7Pj+WuD9gXdajh2TetsrfXH75sh
	 bRKTJl5pdWM4r35QhrXtp/JSVi5jOv6OZyr+2MJ16PrA2DgglI2XMXqf4iXnK3PkSbdyY
	 gkbM+DZXtbSnxcPEZ0sx0lP7KuMOB+JWsMSI1UL9i4DYff7AOPrgfX2se431xjaW3ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
	b=inB4KtL4/3gUOsxz8V4EGdr1GhPVsIDfWUTs8KTpA7TF8XyUS/TnQjz0dlm4aK35Uxwd
	 YmjdZOneO5dX2rD5GU9Yy+/HT7RaqGiA6ptjaSquxeaCkpUq7nih3hMnvWtAXeldqShcX
	 yohx6r44OmG9TKds6lfFZbGTsCSbt9o5mnidDiOlBGj3iOpM7Cpxe4A6/8ZWC13KtV4Se
	 KhGyU2P/8CZob4GlYRQaQ1aCU4ga2Ck1OlSvK2cF1wMCaqHudNnzVmODhqXanmiZWb7gC
	 qJmQ6qWS6glXrmVQ5UFPXe8hPloiR8ymjYYoxHWub7Li6zo3qZLm9CQu5SSzYyCEjcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFWAl0J8;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54FA606A32E
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54FA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFWAl0J8
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso133741eec.1
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069996; x=1797674796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=KFWAl0J84QCjbm4m7HHUIhUq1qHESDgGyCz+wYB/Pqt3KH7sOoeuXhXy6oOA0dc02k
         zzppvNbjuU66HkZQmcQMaqalKRCmUoPSc1GEC7wBniiY4QOdXHa9JjZ5k4s7Ll3xcLzB
         jesGr36bfIZW4QXyA8ivlIoJb9JmkJR3turpb0LiSMrjLt+c40D7FIaOF44V4jyHgH5x
         2Bw32o/dyNiNQZI5eIP+7xqDJBIXEfrfSzE2/y1cy1GYnQ0Leg6mMXaksyMiP9a9S0kM
         tOWVRW7g7MYbEdQN+Z8OCggfiRwKnlh/HSvNwMAqvtyK5Y2FapjGj94iFqb3qDQY5388
         MaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069996; x=1797674796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=mRaSs9jpwQXFg86khuIc2l5yCsSiQ071cSeKu+OPqb0Rf0406C7H+r9nldduLD8U3Z
         Rz4gDDCQNt0zRcZqUsBmARkAit4z0eLAYlWq2iCchZy5T5BGvei1CJyXfOD3pCBObkqQ
         AmjsuuaZsduE56YYF4PlPTDVxpLTfUr/J9E45fEPGtx1wRaYXarj8YQ3civl9yW3FnyS
         ZfehJ8gY7diqc7CKAg9KiiwpAr/YgDIa9dSno+i8g2NpskGCFW27PXVzoYhAhXgur3AR
         qt+gHF4wIJY7LT+rYb0GNtQw+WgwrS0nBqfo2jZ+FjjqZ16KtDvkHVxF8LFfTwJo5pP2
         hoXQ==
X-Forwarded-Encrypted: i=1; AL+hErFWKL0S6B9YWUU204cBcPAKSwEy2ynk5TD1N93Kq6aQ7XtO4OjWw8L10Fr8BHGD2zj3qbTQjhT6QsQlcps=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXcMTkjSDvL23stq0KKEI5+8sUFrlrh06boszt1OAuyf/QUKNs
	Gbgl6FSApLg94/6UMyq+Q/FS4GhoJIwVe8YJrqN0974amQuSJlf8V4g5
X-Gm-Gg: AZFdTZcjXiCUDIdWvnrYEdpVHt1s4mGbc0FW9LyPx4dLv+1dfaBT5hqAyszvQmtUUa6
	5h1+kNQdNYUC5NTmoCeF5RUV3vk9nRSWzjDqXe1aeQ0SkbA9lZG9ddkJq6XCJVbP1jex8nq2C39
	iJFVWkz+xGunSH2bbWo57t8fMZyvvzmvZMHCzKOkWGWgXZtU4bTlEPtsA7SOQc8BgXFV9E8k6DN
	CK9vynlpqIiHddzfSfi0kL9kZMlm7m+WODW+vHd6REc3AGiqkJyV31pRuqxK5i6p8Awi4Ut6wlh
	oEykxpnRxa9gItEPRQtVEtVO7+APaHDjFI+HJnOTJnUF6lx6VRY9viHvQWXX7HGxIjS4PtLQqdu
	tL9EGtETQP9SjlNWESCXASg7FpGqMjB3smcBFgW7yG+BfroBRKdOCw4dIbVc3KPosGa74+eRFA4
	gcIG7ZzYeYKYtN84JjRpCraThv5SKOytVhway68PFsntjLcnqlMT4LQfLu17uat6Is3uES2hpNB
	EzPM60TKjmQDcVdE2ZKb7QZA10jyyYRm0L/KG5g6kPuLNgRXrHG2sb56iztiguHeSEJqKQn9IMU
	wl0abglgySOZKwsNG+SZur70nV2gjjzUWLBmTJxp1d4WSNp9tAlKJewtwzmSO1EC2H3t9ItqOWZ
	FrgUop/LPBIcbIG+Jydp2NzHG3JS0RaqSl03rw4GQEWVuMkDpr6pWB+mDFhpBSvXvz0Xzof/j0C
	OAfEHOxXbVKiu6Q0pCDhQ=
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr1525547eec.16.1797069995806;
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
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
Subject: [PATCH 23/30] ALSA: sscape: remove gameport support
Date: Sat, 12 Dec 2026 02:02:28 -0800
Message-ID: <20261212100235.42454-24-enelsonmoore@gmail.com>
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
it from the sscape sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 sound/isa/sscape.c                         | 10 +---------
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index a18f496a782f..920443d1cf2b 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2020,8 +2020,6 @@ dma
     DMA # (PnP setup)
 dma2
     2nd DMA # (PnP setup, -1 to disable)
-joystick
-    Enable gameport - 0 = disable (default), 1 = enable
 
 This module supports multiple cards.
 
diff --git a/sound/isa/sscape.c b/sound/isa/sscape.c
index 9b615b588cdf..500e1eecf9fb 100644
--- a/sound/isa/sscape.c
+++ b/sound/isa/sscape.c
@@ -41,7 +41,6 @@ static int irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int dma[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
 static int dma2[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
-static bool joystick[SNDRV_CARDS];
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index number for SoundScape soundcard");
@@ -67,9 +66,6 @@ MODULE_PARM_DESC(dma, "DMA # for SoundScape driver.");
 module_param_hw_array(dma2, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma2, "DMA2 # for SoundScape driver.");
 
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable gameport.");
-
 #ifdef CONFIG_PNP
 static int isa_registered __ro_after_init;
 static int pnp_registered __ro_after_init;
@@ -143,7 +139,6 @@ struct soundscape {
 	struct snd_wss *chip;
 
 	unsigned char midi_vol;
-	bool joystick;
 	bool midi_enabled;
 	struct device *dev;
 };
@@ -168,7 +163,6 @@ static void sscape_store_settings(struct soundscape *sscape, int dev)
 	sscape->mpu_irq = mpu_irq[dev];
 	sscape->dma1 = dma[dev];
 	sscape->dma2 = dma2[dev];
-	sscape->joystick = joystick[dev];
 }
 
 /*
@@ -706,7 +700,7 @@ static unsigned get_irq_config(int sscape_type, int irq)
 
 /*
  * Program the SoundScape's board-specific routing and enable the
- * codec path using the resolved IRQ, DMA and joystick settings.
+ * codec path using the resolved IRQ and DMA settings.
  */
 static int sscape_configure_board(struct soundscape *sscape)
 {
@@ -740,8 +734,6 @@ static int sscape_configure_board(struct soundscape *sscape)
 
 		mpu_irq_cfg |= mpu_irq_cfg << 2;
 		val = sscape_read_unsafe(sscape->io_base, GA_HMCTL_REG) & 0xf7;
-		if (sscape->joystick)
-			val |= 0x08;
 		sscape_write_unsafe(sscape->io_base, GA_HMCTL_REG, val | 0xd0);
 		sscape_write_unsafe(sscape->io_base, GA_INTCFG_REG,
 				    0xf0 | mpu_irq_cfg);
-- 
2.43.0

