Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069937;
	b=Z/HWUsxvEP2MwSljyDKMQTI2f2RPU2cGrZgpMolqIcEw4K6/QNh0CpeOneQNiYFV59Ds
	 HdrMtLwzTjLmDJ22QahaEJhSqh+lHfPNbhiaZmPDZ5L44O+SnlGALWogzbJBaoLb/onHf
	 8HVmLS/IBuJjF3wuvzPLJFwZyAPpc3wMa6QiYheVzbqFOwLs7/pdYCumoDptUfX5ceFNa
	 emrJWSNi4nziprRLf+erBXCSj5lmHWe06DW9Tx+qwoMCt3qGuiVjxcCg+JvcVx2TqPmhw
	 cUAAO7BrBqFwsiz7aBrJEiF7hCERhCB1N9aqkvC+nKFpBusv5+whj7v+e/YtIrnAnyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
	b=N0T6nejjEYKbVAB1ytWgXyJl3AMbwqcYIx4Xekck1/JUh+sJeC+cBmjcQA5N99CCRSRS
	 qxBmio1hHZa9GLscM/D6qZgwUUy7awlJat3jr4Tj2j9Prne+Vaq81ItXE8v7leva7quLH
	 oLWA6yCv2TOeN7ffyOCMX0UfXRxlpQ3Suw9iM2ctRJT8Zg9edelMSigQC9F49uxGDEMmc
	 401amLR/CO3oZFeunXuW90XpB8kiV6TR+SBL9IhFEQBFMv6bXG4MceqWUynUDB2SxI306
	 xXgxUoTdLn4KCPoH7fRzFFBQZsKr7FyKitGTahU+G+9qS8o8H2WHZAhI35j/jBWr1GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv;
	arc=none smtp.remote-ip=74.125.82.66
Received: from mail-dl1-f66.google.com (mail-dl1-f66.google.com [74.125.82.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE88F606A325
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE88F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv
Received: by mail-dl1-f66.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1080736c88.1
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069936; x=1797674736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=yL1y9zxvhrUKHtrrnBTAyQa6Xjo1UvhP8uxIObTbH8ZqJl+s6sSjSpo015CljHNHMc
         RuI7tw9VcXTM9jy5tUsjLVaf9QlQfXGDYlmbNvi97SzfxSi66JhkFqvj9DC7rfIDt/5T
         hQj3XcIrdr7BM0u/vMSaR7EEzWh84Nib2fwlIyL6SQjiDVWsJUbSp1psH8cXqpDqY9Bl
         iRH0p6MmwgW3g5bODQ0i7oe56xbTbrn95bmHfufPOCfY4XrzkGQGUFM1FoafpmO3CO7a
         ycskFAayQUBFuMUCtEeYFO2n5MOz3Pvfl49P+3l6P7kte+bhEVv7yXOWcGPF8VDpPTNZ
         aFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069936; x=1797674736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=CLNndd1dHYirrOsVhjkrTr8ooW2/Uu1TryVuyf3FnzlElpGGcG0HOLyZjXqbmYyxgl
         eovO5Z3HyNkziu83jJuReRNmHL8fq3ltJNZokQqAGyXuvorOQT32u1PAzmrz22+bBu21
         jCieZR3sYx2zDMPsCFvCGEC7E+8Mb3u+SgJCUDllP0DRC3RmMASV57R9pt8XuOWL+/pJ
         IlIFpiMKgoGtl0Mhgnjp9GRiXUDRb0QcBJcOeysTHruNbKS+keIujLFXAXRLDfPeZYWu
         JbJo+kTcGXLKrU2tG95985BO/7Xs/PrI6jVr8rCZIktqebU6CobTShN/iq798s72ecMx
         7Gcw==
X-Forwarded-Encrypted: i=1; AL+hErGL1bprRKyA31oA6dF2ai2OfEcc2HMwOnZR0ozzOGjY9Hj270lIveGNijzHyjNzWOrPXjOKSFNuMcLBQN8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9azlfWonYN6wEGro7ldF7tk7XRRxR4cISBkwJWahSWjyJA7a2J
	U1Mxx7im3F/dFz2me16kEEq/Ei8upWqKcqr4LwmXriuLv6W7oP/9HnEF
X-Gm-Gg: AZFdTZdvO6e1DWoTFgOsh16oIwc3JHf0A2rd/CO9ldKgxyd6w6epaDV2odrz37e+nuu
	LD5ik1qPzhoOORocsMiAf8436AdBUpNA1cxXH0T2d1t19nE5jKmCM0irMl/EY9Z7QVWzNNpf0EN
	Jj/IH6qkNE8zZoBS9BwN6Sx5iAqb4ZjWgAIdvKP/dfHI8oqJqmDsCW2Zkr6LFZHRtzaz4wLM6f7
	cWWuBmuHbDtqabwgvFgTY62KF/0PexF9/yFsRegtQTtAcc5OhzWCXdOgcyWBZxCav+3lhi2BuWW
	9pY3T1f5CSxvdxJQkmH1whsHOIMVndcoV+KMUdvtnYj7oQAI/ZKLaoJnIM7LC1NuzfIZZfrtkhA
	aT/Tp/JkFvmI09odshqfWqsUMonaNdGSqKDGBzqZX/nyux6TAYHOBmYSu4NZGJmRpW/gB6fIuVp
	X1+R+ltCFsRgS/vytIcMiqy9m/FIHDRwTsqRHLs3uHj1hqdTDiRIMs3NBc2ZMTcofB8NzA+5/Gw
	+D4Tc9qB3TQzcAQ4lvFjOIAtM0dDlitXI3/gWa8vNi1BLk5al18AkKF2ur+ONfFVXF82+JtPAN0
	tdbMQW+3PHKcCezxE0qyObBwymtELDZdv8/S+kdx/5ZJO7uyNKlbKZ2L56FJHrEW8639ReCv6OY
	Gjlq6Py2Rh+uTPkOEElOV2dPuZbe85ajRZ9vHf6VuY3LA+lnJ425ryQpME9TUfOgFXMJ7A0bOEG
	5ZNi1Q+lT57ukCKPcfXkI=
X-Received: by 2002:a05:7022:318:b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b621119c5emr1983751c88.11.1797069935790;
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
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
Subject: [PATCH 16/30] ALSA: galaxy: explain retained gameport-related code
Date: Sat, 12 Dec 2026 02:02:21 -0800
Message-ID: <20261212100235.42454-17-enelsonmoore@gmail.com>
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

Gameport support is being removed from the kernel. The galaxy sound
driver unconditionally sets a register bit that seems to enable the
gameport. Since it could possibly also affect other functionality and I
am not able to test on hardware, retain it and add a comment explaining
why.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/galaxy/galaxy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/isa/galaxy/galaxy.c b/sound/isa/galaxy/galaxy.c
index aa31744ed582..3a715dd97d87 100644
--- a/sound/isa/galaxy/galaxy.c
+++ b/sound/isa/galaxy/galaxy.c
@@ -365,6 +365,12 @@ static int snd_galaxy_match(struct device *dev, unsigned int n)
 		return 0;
 	}
 
+	/*
+	 * This is a remnant of gameport support. Removing it would probably
+	 * work, but since it could possibly also affect other functionality,
+	 * keeping it is the safer option without access to this hardware to
+	 * test the change.
+	 */
 	config[n] |= GALAXY_CONFIG_GAME_ENABLE;
 	return 1;
 }
-- 
2.43.0

