Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069811;
	b=fLBlxIJ70pWjTqzlSvkG/nY3IHoho/MoaY2p79voeiJS86BN/G7VHeBqgiiLU2S3DKw8
	 DvOpZBesPZxa6e2tYZBwNiEDjK5GBfwFkGYB2zD6hJ1OyhXckQs8x6//DcnDNZmO1UaYa
	 SrPGmXXoWCITHnv9nCjbcqFrJGboRHXerWjEfgiaPjQRDOYV6oyid6qXBNBJswLzrK4i5
	 PN9Iydc6SHBu7x0JiGCpwo1pJL8Sgkc6loK/KzzaBz/E3ys2frTXgEK/StLBjF887wOmb
	 ZIrsTg3ITZMsWddhnSml90FyZX4Wl7CKwgMEvpC4uQAwe7PsI+pb/2W+8kJJVIvdUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4MpyOyD70p0DUT5NEc1LBWcVMN8VBe9zQhH1rtt62lg=;
	b=Vy4xUgn68Igy/B9m/0ON9OuVvAIr1kVM/RrKdAc4U78yYY8yd9b3mUGMkR7ek9tOIX24
	 ZPwfHy1t6fJeGFUT0sT3je39tgQZb9KXDumnhRAlvIFTK4+4lOIDkaIFrh+n8ngYg2WNG
	 fT1H6q6IypKCiSO7jQMRL8D2YeqB2/dXAcMRFclysoHgt6sER18fSLYd3ZIus6pSJUHtt
	 /Moc9NrRJlr1p0dl2zYwQmKVi7yPygN/p5cZTa/wTf6eVzWxBLNFtILvU7G9ChLpyDdDC
	 zUDPP/ZYCUzSttECy0ZiggcsFVq8zFk1mIzXJtzNGoMtO2Drvf4c73FhKBxB1LY3UaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWb4lRci;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179B7606A32C
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179B7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWb4lRci
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so457472eec.0
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069809; x=1797674609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4MpyOyD70p0DUT5NEc1LBWcVMN8VBe9zQhH1rtt62lg=;
        b=fWb4lRciDlUVswyflqny2eBEY0eHZem3rzRGw02hOunckwQj4LGN7pvEjZfnOjfdcE
         1vAq7Yb0dwnYULzwhmcS79nd/xbHk6jr7/2+hjTVer38VfS+XABArDQ+9aOsDnQqPmCf
         ozLJZ+fu+zrLviOVacGmwLC/acMdu8hy66abOCloql8amjjkoqJ1gzkF30kdZ5bNSLwj
         htnzXct1s/WBNGsvYVEXfBRTiVZo9Njymc1OB7UImJqBt8LhO7zVMhszAUaZ5QZK75MM
         NXrcG1OLR0ghhB6oy5SeUpJmuzJC8uAFyWESdFfEMuodpbviDR/rl0QD1+NAMSX5gJH/
         XG2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069809; x=1797674609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4MpyOyD70p0DUT5NEc1LBWcVMN8VBe9zQhH1rtt62lg=;
        b=y10p/QeQuFsukXOYnyV+ll+xRg5W40t4r9PIaZHLFjxPcBFmWy9WGG+xCf1SnMR6FL
         3hxrNltbuTsx30QdQOCjNleEw1Q1QJRgJvkwt326H+v5twb13vqwneb0lqCklXvTKO2f
         f+gpT5oCipdaiHyyTHCNBlsssHfBRIKX+my5ssk5nkk6i87czVmIQLct6fyZVJrq9j9D
         +/xf1UarhfsqM+HFOjSczqsNBJuXV5QQadIvBMmop6ugWnJp0EqNF3VTIm/Wy8wI5/xP
         eWb+sz5LJbukWiUEML5vfZHX6PiH3/WKpmwSV10seeTuf77pO/zjvmkaxgVXO/rgl1rK
         9HEg==
X-Forwarded-Encrypted: i=1; AL+hErHy/JBUdsv+nm9oQvd5WveBEMYFKpd6NqTF2wpL5EGIvzY1uAxHKy8Bn5zqL7LRgdW74gjLworNyR+/u50=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fZDPE46I5Y4mxKhAbnERV1u5DvkvjHkAcKelfGjS59CUFdTHf
	SLV3nZGWoY7Qt5gbf2qIqfvGRLosKqQphnUkYjzC+1NfHEY+Qh50NhmY
X-Gm-Gg: AZFdTZf2J/Rp75W6bz2fsp0E0yQn5BrfkMCkZVIiBS0fFYKS46ZgbAwExRHamNUYovT
	ptkVvTSp4Kbw02RYniGrISvkE5i2gt8M9Kzh1kYqnNWpE3+XA3cpmnDshci10/MiBVUSQjVHbXK
	sx23hr4hdlo+vk9u4LenzI47GU90eNxSLTN5LhysonIgynT6RazCMqTqnzUo1RGHO0Eg7csWL/p
	Kz/GSOl8DZWwylmZRz4nd231UGVs1L/eD1OyRRPJcMrhyqnnNW1SYGdZFhOPr3ReiClCs1cS32E
	Ry786e1gJmCNPIIbr0Kkflet+JAJ+CCQHBqbs9/zdpme4Pbn3ZrW3SgeOwgh9x67lhvm138G+aF
	+o9ObXvWE+z5Xw+WdczjzssBnk78afj8CgUshmMxibaO6qAX5VTgGduh6u3ibs3yErRf797MWtr
	5DqxmmQkZ/vpIsZwFyZmHPl3asPHvIg5RJeQ1BqxaBAbtM+V6x0sPgTbKwGO7U36x2MvoYmkguD
	ENIH3z9UTHS/0nD53TFRbRMTySp5pCtBdJlvL3Eu7fnDJ94afm5cxa5FIQBrMm8m9a6azxku7Lj
	HSefN68d+2KkKlJeNlQs0ah4zgmC2ij0sVKfQ+4RKpqeQnsDpUbHFRA60Z5+hX+kD41SUl20dAz
	EwStxBE1bu3ToXyqn3n6qyQM65IURYlbV2H2xhQcYdoI4+eS+CNPvrF+51mG1AfyVJbDRZ4+tQw
	1IFw6tMG3WE0Vv0LgsyTs=
X-Received: by 2002:a05:701b:2213:b0:1b6:2200:ad4a with SMTP id a92af1059eb24-1b62200b5f9mr834283c88.33.1797069809101;
        Sat, 12 Dec 2026 02:03:29 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:28 -0800 (PST)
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
Subject: [PATCH 04/30] ALSA: au88x0: remove gameport support
Date: Sat, 12 Dec 2026 02:02:09 -0800
Message-ID: <20261212100235.42454-5-enelsonmoore@gmail.com>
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
it from the au88x0 sound drivers.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   2 +-
 sound/pci/au88x0/au8810.c                  |   1 -
 sound/pci/au88x0/au8820.c                  |   1 -
 sound/pci/au88x0/au8830.c                  |   1 -
 sound/pci/au88x0/au88x0.c                  |   3 -
 sound/pci/au88x0/au88x0.h                  |   5 -
 sound/pci/au88x0/au88x0_game.c             | 121 ---------------------
 7 files changed, 1 insertion(+), 133 deletions(-)
 delete mode 100644 sound/pci/au88x0/au88x0_game.c

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index bcc93e77c696..0e00458cff38 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -325,7 +325,7 @@ pcifix
     255 = Autodetect what is required (default)
 
 This module supports all ADB PCM channels, ac97 mixer, SPDIF, hardware
-EQ, mpu401, gameport. A3D and wavetable support are still in development.
+EQ, and mpu401. A3D and wavetable support are still in development.
 Development and reverse engineering work is being coordinated at
 https://savannah.nongnu.org/projects/openvortex/
 SPDIF output has a copy of the AC97 codec output, unless you use the
diff --git a/sound/pci/au88x0/au8810.c b/sound/pci/au88x0/au8810.c
index f712e32d3370..61f3f74e3414 100644
--- a/sound/pci/au88x0/au8810.c
+++ b/sound/pci/au88x0/au8810.c
@@ -10,7 +10,6 @@ static const struct pci_device_id snd_vortex_ids[] = {
 #include "au88x0_pcm.c"
 #include "au88x0_mixer.c"
 #include "au88x0_mpu401.c"
-#include "au88x0_game.c"
 #include "au88x0_eq.c"
 #include "au88x0_a3d.c"
 #include "au88x0_xtalk.c"
diff --git a/sound/pci/au88x0/au8820.c b/sound/pci/au88x0/au8820.c
index aa841b615182..603cf4bbf518 100644
--- a/sound/pci/au88x0/au8820.c
+++ b/sound/pci/au88x0/au8820.c
@@ -10,6 +10,5 @@ static const struct pci_device_id snd_vortex_ids[] = {
 #include "au88x0_core.c"
 #include "au88x0_pcm.c"
 #include "au88x0_mpu401.c"
-#include "au88x0_game.c"
 #include "au88x0_mixer.c"
 #include "au88x0.c"
diff --git a/sound/pci/au88x0/au8830.c b/sound/pci/au88x0/au8830.c
index aeb8d458c629..f7ea83bb3b1b 100644
--- a/sound/pci/au88x0/au8830.c
+++ b/sound/pci/au88x0/au8830.c
@@ -11,7 +11,6 @@ static const struct pci_device_id snd_vortex_ids[] = {
 #include "au88x0_pcm.c"
 #include "au88x0_mixer.c"
 #include "au88x0_mpu401.c"
-#include "au88x0_game.c"
 #include "au88x0_eq.c"
 #include "au88x0_a3d.c"
 #include "au88x0_xtalk.c"
diff --git a/sound/pci/au88x0/au88x0.c b/sound/pci/au88x0/au88x0.c
index 87a24f0c86e7..3321ea7ae43f 100644
--- a/sound/pci/au88x0/au88x0.c
+++ b/sound/pci/au88x0/au88x0.c
@@ -127,7 +127,6 @@ static void snd_vortex_free(struct snd_card *card)
 {
 	vortex_t *vortex = card->private_data;
 
-	vortex_gameport_unregister(vortex);
 	vortex_core_shutdown(vortex);
 }
 
@@ -259,8 +258,6 @@ snd_vortex_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 	if (err < 0)
 		return err;
 
-	vortex_gameport_register(chip);
-
 #if 0
 	if (snd_seq_device_new(card, 1, SNDRV_SEQ_DEV_ID_VORTEX_SYNTH,
 			       sizeof(snd_vortex_synth_arg_t), &wave) < 0
diff --git a/sound/pci/au88x0/au88x0.h b/sound/pci/au88x0/au88x0.h
index f97a0303da3e..8ff72540b1de 100644
--- a/sound/pci/au88x0/au88x0.h
+++ b/sound/pci/au88x0/au88x0.h
@@ -166,9 +166,6 @@ struct snd_vortex {
 
 	int isquad;		/* cache of extended ID codec flag. */
 
-	/* Gameport stuff. */
-	struct gameport *gameport;
-
 	/* PCI hardware resources */
 	unsigned long io;
 	void __iomem *mmio;
@@ -268,8 +265,6 @@ static void vortex_Vort3D_InitializeSource(a3dsrc_t *a, int en, vortex_t *v);
 #endif
 
 /* Driver stuff. */
-static int vortex_gameport_register(vortex_t * card);
-static void vortex_gameport_unregister(vortex_t * card);
 #ifndef CHIP_AU8820
 static int vortex_eq_init(vortex_t * vortex);
 static int vortex_eq_free(vortex_t * vortex);
diff --git a/sound/pci/au88x0/au88x0_game.c b/sound/pci/au88x0/au88x0_game.c
deleted file mode 100644
index 51c154e34026..000000000000
--- a/sound/pci/au88x0/au88x0_game.c
+++ /dev/null
@@ -1,121 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  Manuel Jander.
- *
- *  Based on the work of:
- *  Vojtech Pavlik
- *  Raymond Ingles
- *
- * Should you need to contact me, the author, you can do so either by
- * e-mail - mail your message to <vojtech@suse.cz>, or by paper mail:
- * Vojtech Pavlik, Ucitelska 1576, Prague 8, 182 00 Czech Republic
- *
- * Based 90% on Vojtech Pavlik pcigame driver.
- * Merged and modified by Manuel Jander, for the OpenVortex
- * driver. (email: mjander@embedded.cl).
- */
-
-#include <linux/time.h>
-#include <linux/delay.h>
-#include <linux/init.h>
-#include <sound/core.h>
-#include "au88x0.h"
-#include <linux/gameport.h>
-#include <linux/export.h>
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-#define VORTEX_GAME_DWAIT	20	/* 20 ms */
-
-static unsigned char vortex_game_read(struct gameport *gameport)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-	return hwread(vortex->mmio, VORTEX_GAME_LEGACY);
-}
-
-static void vortex_game_trigger(struct gameport *gameport)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-	hwwrite(vortex->mmio, VORTEX_GAME_LEGACY, 0xff);
-}
-
-static int
-vortex_game_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-	int i;
-
-	*buttons = (~hwread(vortex->mmio, VORTEX_GAME_LEGACY) >> 4) & 0xf;
-
-	for (i = 0; i < 4; i++) {
-		axes[i] =
-		    hwread(vortex->mmio, VORTEX_GAME_AXIS + (i * AXIS_SIZE));
-		if (axes[i] == AXIS_RANGE)
-			axes[i] = -1;
-	}
-	return 0;
-}
-
-static int vortex_game_open(struct gameport *gameport, int mode)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-
-	switch (mode) {
-	case GAMEPORT_MODE_COOKED:
-		hwwrite(vortex->mmio, VORTEX_CTRL2,
-			hwread(vortex->mmio,
-			       VORTEX_CTRL2) | CTRL2_GAME_ADCMODE);
-		msleep(VORTEX_GAME_DWAIT);
-		return 0;
-	case GAMEPORT_MODE_RAW:
-		hwwrite(vortex->mmio, VORTEX_CTRL2,
-			hwread(vortex->mmio,
-			       VORTEX_CTRL2) & ~CTRL2_GAME_ADCMODE);
-		return 0;
-	default:
-		return -1;
-	}
-
-	return 0;
-}
-
-static int vortex_gameport_register(vortex_t *vortex)
-{
-	struct gameport *gp;
-
-	vortex->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(vortex->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "AU88x0 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(vortex->pci_dev));
-	gameport_set_dev_parent(gp, &vortex->pci_dev->dev);
-
-	gp->read = vortex_game_read;
-	gp->trigger = vortex_game_trigger;
-	gp->cooked_read = vortex_game_cooked_read;
-	gp->open = vortex_game_open;
-
-	gameport_set_port_data(gp, vortex);
-	gp->fuzz = 64;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void vortex_gameport_unregister(vortex_t * vortex)
-{
-	if (vortex->gameport) {
-		gameport_unregister_port(vortex->gameport);
-		vortex->gameport = NULL;
-	}
-}
-
-#else
-static inline int vortex_gameport_register(vortex_t * vortex) { return -ENOSYS; }
-static inline void vortex_gameport_unregister(vortex_t * vortex) { }
-#endif
-- 
2.43.0

