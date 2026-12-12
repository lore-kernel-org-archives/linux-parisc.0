Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069850;
	b=pL9tiUDbsj7Y0UInslctZHTq7V58G4tjYn6/CMOe0FqtC5Oq/pqEjF34LPUXXI7HXIkj
	 U77GhlZgp0riH0p4JgRb4U8qu+lrlV0JB4RVcBLrGgvIFEIORv4PZ8MztTup37Sxq6m6f
	 qVH0mt3e2kiX6CRfE62nLwqRtezQI2pjoOC2qJYrEokf+865X4YyI4prRa29uyrU2SRZE
	 gD+2sZwkxuL7l0ZzF/xDaQ8QRZfXTVGcRUfsOsnrcfP1F5t9AdNd0vKCXc+o9/KflWX5s
	 MLag/KFyqKAvsp5nyijOQE+msC2YM5EukpxZPTwN9X7jKRFjcxmnqiYrouNPZwgZgWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
	b=AnR0dToDMkyM9xZCuJU79xd+NoEu95uB956N9+/6DVtm62YK6A1PuzSs8ymOR3qHllqw
	 wjFXl6NLC11/dCkyGieL3Q9N2yx4lzDdzRKSGwAwWuFzircHg41twS/7O3fUoHC9O5EgM
	 3i21DCrjrMZ40PzBWzat2KCH2snzFY8CN/aMUFpJUz6k/34GcVrVdKlgaNoMIWxW2gmIk
	 g+k7WeQhnNHeZjQRQsFObd8AW3MlPEz8ZmcQfahpbfgLuMJvRVNSlZKtoiIY7qp3XAfJ7
	 5HhsTMj3+iherbscAXUjwHHSTlDGQ75URciz5dDwT56wgdzkvV+HlSs/kjzFQ1zloUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9WyHoM;
	arc=none smtp.remote-ip=74.125.82.67
Received: from mail-dl1-f67.google.com (mail-dl1-f67.google.com [74.125.82.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104BB606A68D
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104BB606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9WyHoM
Received: by mail-dl1-f67.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1079908c88.1
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069849; x=1797674649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
        b=yK9WyHoMUe9cLbA+hGpt8mHMF4HQ4IUOjhIUejoUwxEoWArKIwm9ugrOK00P0p0S9S
         OHwgmviFT8M4EHxkXnlZxUvxwQQhw7OPLU5L1GwHTZn+VsVEJfcYKdqbCQZPEU7SP8jf
         Dw7HIr8J0SmwOmS7uGNCrceXbZ7KyZWF+dcwMXsvD4GysXZBGLbPWBdqpJ8uwE9SjDpp
         uAKTobyujUusm98RxWO0MSUoS0fYUWKkMHOLgKr64CfxsYGMd7bp26CxchDsaaifsBOL
         1APqtGfetlo5Q6yu9P6Wdh6fRjNm07/JAldPlWZGxgtyC6I302tmIUl+foamaDhTy4gE
         ZYzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069849; x=1797674649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
        b=j5LxXgFVJ3uSsqBmcjjB9sYTtou7wHSeRgGMNlt+jfoanevMnkxCBeOhisXcRWL0pG
         Vuz+XnbCLlTsEBAHQdCCzB/Z9H9CV480kZDeph9rYFsBWKbzYDese1TKEk48StNlz3E0
         96Qu72qB81VKyYvw28geTzSM6qs0nYiGewxqiJqlUWZJPBNQ7Q2ciC7dvSuVPwLvS4TG
         eOphlt8ZaWTpb9FhwC1x4TausEMdNRTPH1dsoR7+9yjjbgVPacD1nV+iefRht8owJfpk
         rhxtSvHsX1pCycmxoDOxjTywBqR7vkrdl5u3vc3KpMuf/+mvRyFT5f+FrGacVI0/yRUz
         Ie1w==
X-Forwarded-Encrypted: i=1; AL+hErEOypmwdykPYKHp8IWT0xyuJ55ijIGWJpJ2u2gKPsq3uYaeq8BPEA2fJKeKKN0ALKgmBVFUxl1KzlLmek4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ajinDlDr1xSUFaqGgan2FXRE3ekgoxC8zsXgd3bkvGXbmIYuI
	KZyI6VcFmvbrD5WJ4p+zmjSIKvY9F+Ov7tJJCHky7Cz1fpNQB+pHw+65
X-Gm-Gg: AZFdTZcDt2/sJJF46Cp3rHGDTYpd5o33OW0QaO+Svl2eE+7jNLtrrNFf2pRjycEnpIh
	rHhICemOlLIhSN1T2Kf+QekNENZnAJ+fElS5eSOe2Xur+yTTBen2HYwPsrKzX578BSMGR6foMQh
	tH6F3v/rlaiedtgmdb7l2RGT48FT2Tg/QxB/jOkx+YwZWgN5FFWetQ4vugVwyz8JSmomQvjSer6
	/h3uiFgg04zxp3GRfozWNLBNR3/yfIwlcNlZRTALUnEXdvpxnlJPtdDybMMXgj6x/ZuHviG3vjl
	+tjwQtFYACT8sSIL3Xy/CqxhOrg4WELVcZA9578f/ThkzzrqyqAVpcPx4H69CZXVxC/j5XixzXI
	t/Fz03gkd86vxQ5SyhVBGG+RuJZcChGeyKLxByec/+oylQNMfiv3sYQDTvUtx7SjSYHzKFyEaEz
	7k5lPdVeNhCPzsTDwACqDl/sqeapbfObG9P76hsIKdEEqlwzh88KcflWLe9hEJmVii1yuFz7kSn
	vh2pH5d+hPj6Yx5HPFqcp+1psFtPDiGgoGPGX1GVS3JA+GkZLJXjM2/sF05VxdOqTBahHyI3RS7
	5dSbz5NmBxSiEgSRSdcMlWKDhzlGnSpuBEvlm8FbFn/3bBcWi5UZmMCNKNs+0BTTP9DvhlX6Ldx
	189dVPTd/2z8bEfO6O2E8Y8i56CPlxCzTDfa42/37OC9LpqoV6sajEN05dFntvH98w3zxx8+nLg
	p0eLR4PrjBncD1TpAP7cM=
X-Received: by 2002:a05:701b:4651:20b0:1ae:d447:6c84 with SMTP id a92af1059eb24-1b62145804fmr1061777c88.19.1797069848959;
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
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
Subject: [PATCH 09/30] ALSA: cs46xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:14 -0800
Message-ID: <20261212100235.42454-10-enelsonmoore@gmail.com>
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
it from the cs46xx sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/cs46xx/cs46xx.c     |   2 -
 sound/pci/cs46xx/cs46xx.h     |   3 -
 sound/pci/cs46xx/cs46xx_lib.c | 106 ----------------------------------
 3 files changed, 111 deletions(-)

diff --git a/sound/pci/cs46xx/cs46xx.c b/sound/pci/cs46xx/cs46xx.c
index a4a0b36290d9..c22becac4c18 100644
--- a/sound/pci/cs46xx/cs46xx.c
+++ b/sound/pci/cs46xx/cs46xx.c
@@ -105,8 +105,6 @@ static int snd_card_cs46xx_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	snd_cs46xx_gameport(chip);
-
 	strscpy(card->driver, "CS46xx");
 	strscpy(card->shortname, "Sound Fusion CS46xx");
 	sprintf(card->longname, "%s at 0x%lx/0x%lx, irq %i",
diff --git a/sound/pci/cs46xx/cs46xx.h b/sound/pci/cs46xx/cs46xx.h
index c4f0a0b94270..fafce27e1205 100644
--- a/sound/pci/cs46xx/cs46xx.h
+++ b/sound/pci/cs46xx/cs46xx.h
@@ -1690,8 +1690,6 @@ struct snd_cs46xx {
 	int accept_valid;	/* accept mmap valid (for OSS) */
 	int in_suspend;
 
-	struct gameport *gameport;
-
 #ifdef CONFIG_SND_CS46XX_NEW_DSP
 	struct mutex spos_mutex;
 
@@ -1727,6 +1725,5 @@ int snd_cs46xx_pcm_center_lfe(struct snd_cs46xx *chip, int device);
 int snd_cs46xx_mixer(struct snd_cs46xx *chip, int spdif_device);
 int snd_cs46xx_midi(struct snd_cs46xx *chip, int device);
 int snd_cs46xx_start_dsp(struct snd_cs46xx *chip);
-int snd_cs46xx_gameport(struct snd_cs46xx *chip);
 
 #endif /* __SOUND_CS46XX_H */
diff --git a/sound/pci/cs46xx/cs46xx_lib.c b/sound/pci/cs46xx/cs46xx_lib.c
index 8f7e1716f2ea..1800050fde2d 100644
--- a/sound/pci/cs46xx/cs46xx_lib.c
+++ b/sound/pci/cs46xx/cs46xx_lib.c
@@ -37,7 +37,6 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/mutex.h>
 #include <linux/export.h>
 #include <linux/module.h>
@@ -2631,109 +2630,6 @@ int snd_cs46xx_midi(struct snd_cs46xx *chip, int device)
 	return 0;
 }
 
-
-/*
- * gameport interface
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static void snd_cs46xx_gameport_trigger(struct gameport *gameport)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	snd_cs46xx_pokeBA0(chip, BA0_JSPT, 0xFF);  //outb(gameport->io, 0xFF);
-}
-
-static unsigned char snd_cs46xx_gameport_read(struct gameport *gameport)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return snd_cs46xx_peekBA0(chip, BA0_JSPT); //inb(gameport->io);
-}
-
-static int snd_cs46xx_gameport_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-	unsigned js1, js2, jst;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	js1 = snd_cs46xx_peekBA0(chip, BA0_JSC1);
-	js2 = snd_cs46xx_peekBA0(chip, BA0_JSC2);
-	jst = snd_cs46xx_peekBA0(chip, BA0_JSPT);
-	
-	*buttons = (~jst >> 4) & 0x0F; 
-	
-	axes[0] = ((js1 & JSC1_Y1V_MASK) >> JSC1_Y1V_SHIFT) & 0xFFFF;
-	axes[1] = ((js1 & JSC1_X1V_MASK) >> JSC1_X1V_SHIFT) & 0xFFFF;
-	axes[2] = ((js2 & JSC2_Y2V_MASK) >> JSC2_Y2V_SHIFT) & 0xFFFF;
-	axes[3] = ((js2 & JSC2_X2V_MASK) >> JSC2_X2V_SHIFT) & 0xFFFF;
-
-	for(jst=0;jst<4;++jst)
-		if(axes[jst]==0xFFFF) axes[jst] = -1;
-	return 0;
-}
-
-static int snd_cs46xx_gameport_open(struct gameport *gameport, int mode)
-{
-	switch (mode) {
-	case GAMEPORT_MODE_COOKED:
-		return 0;
-	case GAMEPORT_MODE_RAW:
-		return 0;
-	default:
-		return -1;
-	}
-	return 0;
-}
-
-int snd_cs46xx_gameport(struct snd_cs46xx *chip)
-{
-	struct gameport *gp;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "CS46xx Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gameport_set_port_data(gp, chip);
-
-	gp->open = snd_cs46xx_gameport_open;
-	gp->read = snd_cs46xx_gameport_read;
-	gp->trigger = snd_cs46xx_gameport_trigger;
-	gp->cooked_read = snd_cs46xx_gameport_cooked_read;
-
-	snd_cs46xx_pokeBA0(chip, BA0_JSIO, 0xFF); // ?
-	snd_cs46xx_pokeBA0(chip, BA0_JSCTL, JSCTL_SP_MEDIUM_SLOW);
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static inline void snd_cs46xx_remove_gameport(struct snd_cs46xx *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-int snd_cs46xx_gameport(struct snd_cs46xx *chip) { return -ENOSYS; }
-static inline void snd_cs46xx_remove_gameport(struct snd_cs46xx *chip) { }
-#endif /* CONFIG_GAMEPORT */
-
 #ifdef CONFIG_SND_PROC_FS
 /*
  *  proc interface
@@ -2848,8 +2744,6 @@ static void snd_cs46xx_free(struct snd_card *card)
 	if (chip->active_ctrl)
 		chip->active_ctrl(chip, 1);
 
-	snd_cs46xx_remove_gameport(chip);
-
 	if (chip->amplifier_ctrl)
 		chip->amplifier_ctrl(chip, -chip->amplifier); /* force to off */
 	
-- 
2.43.0

