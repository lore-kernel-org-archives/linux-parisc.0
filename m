Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069856;
	b=GbgRVMSNAiU2Is7qCxWWCZ7CZOGucCVFh1WW4SpcJzUn/EAxI7PQlqjhqTfM2586GOgH
	 MNndv7RGyf7xDNuuoJN3kFAv00bCx0ab/KxXFK1qo8zSbLES32kbTBS1zdJ3N3PGlrZah
	 vk6bneMDMM/UWIszmP3Cg3S+UXbNy0WcqKzQur8Tj7xCsgK2uynq0wZUVNbJmh5fYi7y/
	 5WodGnotsWHMbVeGAUjOwjRPSoe6ZThDKwZ+/ahmaPO6reO4BjMnui41zZDFBp1ZNkGTc
	 6mWnN8IGuDMauQ8IjYdnZOiOmE8dvTBt6HD4CQfO5yNey2uJ8BhRQXIt8pHCNoBHADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qIbCgKg9ZUMkVbunY6YQZLrp3znsIGU9sVgHTbX9IFk=;
	b=qqlF307lsM9obQJhxr6g0I5NVC3VtAE5FenBAao6fAX2XpYhMcNulkh/RpIhPs1luGQp
	 0OjUq57UAutwJYR28xhOCVAgmX093P7PDe+4W4fwGDGdJcWQ84ZxDC/Iu8SW/1+ISHsMk
	 Qy865oWI3Q6AE9NDM0rfWZ97XMML0sCrKO9FbWnHsrNcYJ/lUmDlCPK3AQE9yRiEPBXmo
	 /WuVGfpdt5396DGSO3aXaxuSf9tpodNVJyqBeW2aLkHhDS22NbU43HeOOZPIebq23Sb3g
	 EKIZ3zJMXLWSUUfFoITi6QxC4kRFKlBqrlcoeIsPB3fNlKKjE1htOFB57B7KtUInABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP48QaUX;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05249606A338
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05249606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP48QaUX
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so782372c88.0
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069855; x=1797674655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIbCgKg9ZUMkVbunY6YQZLrp3znsIGU9sVgHTbX9IFk=;
        b=lP48QaUXAS3eYL8pBWAn/wrPMBgqALv/mNz+1Q95nVHScVIkpg6JJcGIKocUDPRcEN
         +jhAoeWHT998n0tBbACuxddQMGlxOSYsW0FVsu96FVhl6qQdYwBWPhk5fML8g4l5reCb
         efEhMq0IJ+n29mL4YFRHIElo8khf573TypuAVL57SkvRSwldOC4tS6OJyV1rtCpnuHJJ
         dWmy6J5Yl3Ism09KTTwnAzmgtzyPrDm3HM0DyTZw7acfE9ORdhTIXSHEWyldj8w6S0/M
         mTSsCxQCjKBvCwga0ZsytkrM60DqP2LqnFGQXqwHdvD4lsDkuid9MbkiGNObccING17j
         kPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069855; x=1797674655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIbCgKg9ZUMkVbunY6YQZLrp3znsIGU9sVgHTbX9IFk=;
        b=IqAsgnVN7bjMgFuufXmQCi/6q9f8lJuauaqrOnWdSKd0Sbzth/zdU6WD/iz2DbjOle
         D8PENxz2+3nZ+ep3NOW1GdT4Caq7qr6T2HarGapqucjDnS+bmP9OSmiDSEy3LIbVWDsY
         p2FJV5TIZVIC8zN459LXdj3aW9/WT3ZfnGmljzZtfLrQwUtBhtJqQAkA3vW9qGj6Y2HY
         AE+DpKJbKT3BgqODdGgCl/EfGaIu1lldxB8dUJuDDNZtZixJHEQHI39EGRrAt28gA/YX
         xaDhWee5jX0q9qWZ9WwZ+IkR4vW3KWsJavBmw9+OWMIWcTyWwHB22htn8t97/LVYpoVZ
         4zyA==
X-Forwarded-Encrypted: i=1; AL+hErFHlB6aFNlYDUBIWUXfESnFEmVz03+9EMuDAZMuqZ9RtmKWhsUzQQHc7NS/811cGpTs39euSoNtu+JKdqE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1OIBurSUonTwEkUb2sw+KGaE6SAiTs1LcjVaJ7XPJCRjbwf3o
	+AWHDwkNIvT+GcAWCocNlF2grCu+a/aQnYR+WdgNV12YCHnBFw6M6BcB
X-Gm-Gg: AZFdTZcwbSPbPwJK+B1LYRQ4/DHhXbWmyy6KtN1CKFdzGQN8jD3QuOyUJIuupObdeIb
	rWxzaBgSuQFBhhagJmi3YkV5PSsFao18fHPaEQytqEG1BJcGhtIYZ7b9T7uc0p9jo8pe1KTh8MJ
	Sn4FmzINtK7CG09Gy9r759J/CuWh4dm3e9QXkhZufoqjTTKTq6Rd59RdEiniCRCoezDr6+fZL5/
	WcxWSnQIPoPIdyt5fg+CjT8J0l/ukVX94xwaBA+wpy4Qnxag9f49ziAZxvkitwK14H6oCBI99w5
	BoXXWuvBtHDK08a+YAfYF4qGKkzscIYghHBEl7KnFMUEFPxs8M7ABaKigcf6k0kf6kBU4htw4sW
	grjqHFgzEiu3GaSmgro7+jLRPU8rU+fZEFjyHAnRQIIUn0f4pRGPSwHgi2ibwijAPzuhtJNhqnr
	yB6yFmggBTuKgbwokTRuuKAz5kSH4Ldk/BpxFANSs4gcOaC5t5GB6C9IqjokmCW/+/BAjpM03tN
	07hfXn52gcsBxn77AzNNyYbWyiJ2weUuFa4vjfHHL8gwiAt+W4x0im6fR/6AJzl36UPh6TwDVTx
	xUK85nnQMOSasVNFEStFPrUmYeNdmV5CZz9c6gB7CIRmk5gNe81fvTi8xWtk/5mzSZFdEqk8BEG
	IgplBIgE9QwiOEQPD0x0xLj4eoUqNYUcUEntShueeXeeWzQzdrc6VSk2m60FON/Q+1nWewWh7ej
	ZMvomYnEik/gTEVW5XUCk=
X-Received: by 2002:a05:701a:cc46:20b0:168:3243:c937 with SMTP id a92af1059eb24-1b621b2a0bdmr883119c88.16.1797069854949;
        Sat, 12 Dec 2026 02:04:14 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:14 -0800 (PST)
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
Subject: [PATCH 10/30] ALSA: emu10k1: remove gameport support
Date: Sat, 12 Dec 2026 02:02:15 -0800
Message-ID: <20261212100235.42454-11-enelsonmoore@gmail.com>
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
it from the emu10k1 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/mips/configs/mtx1_defconfig      |   1 -
 arch/powerpc/configs/ppc6xx_defconfig |   1 -
 drivers/input/gameport/Kconfig        |  10 ---
 drivers/input/gameport/Makefile       |   1 -
 drivers/input/gameport/emu10k1-gp.c   | 108 --------------------------
 sound/pci/emu10k1/emu10k1_main.c      |  14 +---
 6 files changed, 4 insertions(+), 131 deletions(-)
 delete mode 100644 drivers/input/gameport/emu10k1-gp.c

diff --git a/arch/mips/configs/mtx1_defconfig b/arch/mips/configs/mtx1_defconfig
index 095176c3dbee..4866786baf91 100644
--- a/arch/mips/configs/mtx1_defconfig
+++ b/arch/mips/configs/mtx1_defconfig
@@ -321,7 +321,6 @@ CONFIG_SERIO_RAW=m
 CONFIG_GAMEPORT=m
 CONFIG_GAMEPORT_NS558=m
 CONFIG_GAMEPORT_L4=m
-CONFIG_GAMEPORT_EMU10K1=m
 CONFIG_GAMEPORT_FM801=m
 CONFIG_VT_HW_CONSOLE_BINDING=y
 CONFIG_SERIAL_8250=m
diff --git a/arch/powerpc/configs/ppc6xx_defconfig b/arch/powerpc/configs/ppc6xx_defconfig
index 8aab229fb909..a5997562cee1 100644
--- a/arch/powerpc/configs/ppc6xx_defconfig
+++ b/arch/powerpc/configs/ppc6xx_defconfig
@@ -543,7 +543,6 @@ CONFIG_INPUT_UINPUT=m
 CONFIG_SERIO_RAW=m
 CONFIG_GAMEPORT_NS558=m
 CONFIG_GAMEPORT_L4=m
-CONFIG_GAMEPORT_EMU10K1=m
 CONFIG_GAMEPORT_FM801=m
 # CONFIG_LEGACY_PTYS is not set
 CONFIG_SERIAL_NONSTANDARD=y
diff --git a/drivers/input/gameport/Kconfig b/drivers/input/gameport/Kconfig
index fe73b26e647a..009a168485f4 100644
--- a/drivers/input/gameport/Kconfig
+++ b/drivers/input/gameport/Kconfig
@@ -43,16 +43,6 @@ config GAMEPORT_L4
 	  To compile this driver as a module, choose M here: the
 	  module will be called lightning.
 
-config GAMEPORT_EMU10K1
-	tristate "SB Live and Audigy gameport support"
-	depends on PCI
-	help
-	  Say Y here if you have a SoundBlaster Live! or SoundBlaster
-	  Audigy card and want to use its gameport.
-
-	  To compile this driver as a module, choose M here: the
-	  module will be called emu10k1-gp.
-
 config GAMEPORT_FM801
 	tristate "ForteMedia FM801 gameport support"
 	depends on PCI && HAS_IOPORT
diff --git a/drivers/input/gameport/Makefile b/drivers/input/gameport/Makefile
index 73ad8fe4db79..475f59c79e08 100644
--- a/drivers/input/gameport/Makefile
+++ b/drivers/input/gameport/Makefile
@@ -6,7 +6,6 @@
 # Each configuration option enables a list of files.
 
 obj-$(CONFIG_GAMEPORT)		+= gameport.o
-obj-$(CONFIG_GAMEPORT_EMU10K1)	+= emu10k1-gp.o
 obj-$(CONFIG_GAMEPORT_FM801)	+= fm801-gp.o
 obj-$(CONFIG_GAMEPORT_L4)	+= lightning.o
 obj-$(CONFIG_GAMEPORT_NS558)	+= ns558.o
diff --git a/drivers/input/gameport/emu10k1-gp.c b/drivers/input/gameport/emu10k1-gp.c
deleted file mode 100644
index ee97621df59d..000000000000
--- a/drivers/input/gameport/emu10k1-gp.c
+++ /dev/null
@@ -1,108 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  Copyright (c) 2001 Vojtech Pavlik
- */
-
-/*
- * EMU10k1 - SB Live / Audigy - gameport driver for Linux
- */
-
-#include <asm/io.h>
-
-#include <linux/module.h>
-#include <linux/ioport.h>
-#include <linux/gameport.h>
-#include <linux/slab.h>
-#include <linux/pci.h>
-
-MODULE_AUTHOR("Vojtech Pavlik <vojtech@ucw.cz>");
-MODULE_DESCRIPTION("EMU10k1 gameport driver");
-MODULE_LICENSE("GPL");
-
-struct emu {
-	struct pci_dev *dev;
-	struct gameport *gameport;
-	int io;
-	int size;
-};
-
-static const struct pci_device_id emu_tbl[] = {
-
-	{ 0x1102, 0x7002, PCI_ANY_ID, PCI_ANY_ID }, /* SB Live gameport */
-	{ 0x1102, 0x7003, PCI_ANY_ID, PCI_ANY_ID }, /* Audigy gameport */
-	{ 0x1102, 0x7004, PCI_ANY_ID, PCI_ANY_ID }, /* Dell SB Live */
-	{ 0x1102, 0x7005, PCI_ANY_ID, PCI_ANY_ID }, /* Audigy LS gameport */
-	{ 0, }
-};
-
-MODULE_DEVICE_TABLE(pci, emu_tbl);
-
-static int emu_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
-{
-	struct emu *emu;
-	struct gameport *port;
-	int error;
-
-	emu = kzalloc_obj(*emu);
-	port = gameport_allocate_port();
-	if (!emu || !port) {
-		printk(KERN_ERR "emu10k1-gp: Memory allocation failed\n");
-		error = -ENOMEM;
-		goto err_out_free;
-	}
-
-	error = pci_enable_device(pdev);
-	if (error)
-		goto err_out_free;
-
-	emu->io = pci_resource_start(pdev, 0);
-	emu->size = pci_resource_len(pdev, 0);
-
-	emu->dev = pdev;
-	emu->gameport = port;
-
-	gameport_set_name(port, "EMU10K1");
-	gameport_set_phys(port, "pci%s/gameport0", pci_name(pdev));
-	port->dev.parent = &pdev->dev;
-	port->io = emu->io;
-
-	if (!request_region(emu->io, emu->size, "emu10k1-gp")) {
-		printk(KERN_ERR "emu10k1-gp: unable to grab region 0x%x-0x%x\n",
-			emu->io, emu->io + emu->size - 1);
-		error = -EBUSY;
-		goto err_out_disable_dev;
-	}
-
-	pci_set_drvdata(pdev, emu);
-
-	gameport_register_port(port);
-
-	return 0;
-
- err_out_disable_dev:
-	pci_disable_device(pdev);
- err_out_free:
-	gameport_free_port(port);
-	kfree(emu);
-	return error;
-}
-
-static void emu_remove(struct pci_dev *pdev)
-{
-	struct emu *emu = pci_get_drvdata(pdev);
-
-	gameport_unregister_port(emu->gameport);
-	release_region(emu->io, emu->size);
-	kfree(emu);
-
-	pci_disable_device(pdev);
-}
-
-static struct pci_driver emu_driver = {
-        .name =         "Emu10k1_gameport",
-        .id_table =     emu_tbl,
-        .probe =        emu_probe,
-	.remove =	emu_remove,
-};
-
-module_pci_driver(emu_driver);
diff --git a/sound/pci/emu10k1/emu10k1_main.c b/sound/pci/emu10k1/emu10k1_main.c
index b2fe2d164ba8..5c05ec16ffb1 100644
--- a/sound/pci/emu10k1/emu10k1_main.c
+++ b/sound/pci/emu10k1/emu10k1_main.c
@@ -284,18 +284,12 @@ static int snd_emu10k1_init(struct snd_emu10k1 *emu, int enable_ir)
 			outl(HCFG_AUDIOENABLE |
 			     HCFG_AC3ENABLE_CDSPDIF |
 			     HCFG_AC3ENABLE_GPSPDIF |
-			     HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
+			     HCFG_AUTOMUTE, emu->port + HCFG);
 		else
-			outl(HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
-	/* FIXME: Remove all these emu->model and replace it with a card recognition parameter,
-	 * e.g. card_capabilities->joystick */
-	} else if (emu->model == 0x20 ||
-	    emu->model == 0xc400 ||
-	    (emu->model == 0x21 && emu->revision < 6))
+			outl(HCFG_AUTOMUTE, emu->port + HCFG);
+	} else {
 		outl(HCFG_LOCKTANKCACHE_MASK | HCFG_AUTOMUTE, emu->port + HCFG);
-	else
-		/* With on-chip joystick */
-		outl(HCFG_LOCKTANKCACHE_MASK | HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
+	}
 
 	if (enable_ir) {	/* enable IR for SB Live */
 		if (emu->card_capabilities->emu_model) {
-- 
2.43.0

