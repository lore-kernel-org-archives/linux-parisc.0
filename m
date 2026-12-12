Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069958;
	b=gApjkX0KMUJKdy7PVSOKYW4rd/9d6r6gdn4WMSIqlXjHgctwRYBccr+XgMrk2QoPWpKg
	 +R0Jhe4MOs5ZkUVw+uDO69jMJ717iCN5lERaB2aQ3XN3KQgoQorVxGcbtrkWzYsp2UbYR
	 kd5dKlATXz4DSKj22KNI8JqrfgAM/16PBgwUU1DBdrPvW4y45XXBqgKW3XPezi2w29Jvs
	 sQrcX3lz8t9OHB3NGwa0cDvGbSZDDRJPnz/HobZ8kAHvJiw05M6TrUVl0VBb2bBuOeODn
	 0Tcg1JwrUMX7Pju3fqj0zwxLO0McJfyw8XOf0rn+KKskUglAv3Z3gdWOszNJNwF2GvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
	b=gjCrzpC9eD6NzSA1NouyHDBFxDhlNRoVmQE3rEiV7XCH6D3gLZ04rHOBtAF4VChke+K8
	 MqYQbetyI+6kXPB3eBB50AuICEo24mWEURNWB3RRLCP74NoCKsVuFp49Y1G618zpamQRy
	 m6JCzkX4OyBEbdQ65VUNbC8Udr2svDvLYwCotZFRITfLEYqBURe+HBUANYu4ekFqszXgJ
	 Yp5Y87Foz8rPHEKuN4xto9+xKnJ/t7YHa0vibU4uH1dZjCRbWJqS4OlI1lm2nYUPh24+O
	 0220obygB17DN03QBZ9o1bbyKaf3/ymODRKd9LZz3vRTm/L4Lcjgo3yixkAT6+VmW6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B2C606A31A
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso818830c88.0
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069957; x=1797674757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=bVAH0SppFhamwpwob5UTcD52zi6C9+5ZI8+w/giQdo8zH9RxeMurApquUcxbb3iXcO
         BNtzAp33hJ/biZ6XGF6celAR/k/+2xOSvdzJqbzVrl1W6vZO68gITDhL8rpOeDo5gAYp
         L0Q6Qj4adIHRoeqawoFyuPb5eD0SKkkg2fQTknToysUOEFtfz5pVlCT2j2d65bM/rxcY
         jSkQfjNgkunrcaj4Df3QMygx+b8s8B34r/Mk0Jfc48fOa1dMCimXWOsabhHkQdYFszak
         nKkuYUVZud2kWGl1YIf1S3fsO8EujoPYYmgjbBUkJZzcHdzd6JmyZUwKkM47gpMHVQUN
         Uhcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069957; x=1797674757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=Hf90ipq5X+67+DJ/siSN07poMUcJWUcJlJpLeX511veSYw4jqa2BWnXhpasihf8dJO
         MCc7mK9A1973SlEZnz7Occ2H8czYgdo+76S2q3rcI6DwvnzGCt0jFVJyLuoBo2ysJBKE
         +1l8L77mKohOO5J6Uc7MMcozIluakIbPbT4WD35TAb2auYulW4q7DXK5R1/k/sXCQJTb
         EGaEx8OEWUnJn0enx1t9ndbId/8Fb7Jo45hR+cOYJNXPGrNxejGUey1atsmog90nSpQN
         L+0Pyld9Fn3LZAg8YmKq/ehebNtg1T4zoq8Gxi6C3/gpQfQhQiH9ZQdvq61hqgLxVfiC
         T0Qw==
X-Forwarded-Encrypted: i=1; AL+hErHayWKeE7iwLuFfIUwwMK2HSBZ5csHvrN5MOjYvum3LnuNYgihGhThYQ3VAc05JgSJbtPqeovIkAkWckG8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UOhXZkMT7zgL2xBhrDpLBJUsTstjL2TDmYcy7pSoG0+8dvSTG
	duGZMWdSFspq4rZIYHZfcBGbSVQvvqymgUTQt37oCnGsILqFaPwqZywr
X-Gm-Gg: AZFdTZdTfEDqDBAhERMN9mnW4oftGfni3R/QWOmzXC3rjwQ58NzY/JmAr256aGKDT47
	Gr4p0LF4kqKnSCzLdU/P4Lq/It23EL9xr6eY1hYWVoMVs9dwhn73/MXR4kOEic8lmHqRV7qZMDS
	icbWzvxZ52wb56z1m/llqHIRtNMMF24lM2nsuofp2m1cPVXFdLdptK+kAw+dactrdsgepSE4nGg
	9XpozzAAWfHrW3/O2FG3Jl6RY4yoV89WrVVweT1KGX0EmA3quSS5JpCCbEqQEaNiCxQJ6DCBMNO
	iYoBKFhFrfeO8FLoOZlfBFwucfrzOSgmlTZwdv3nX3f0MSzXwSqKmtH4Ny/Fg1lPgeCeuUrwxDF
	FEgjkEwj3bAI1I/UnW33GMTM0UKOPldkhdAYmcnadN/D3HqiOA1GP3ywaE83X9fLHAjP6RQ8JdB
	Lvd2Wz7eoQ08t56a8QsJsdlB7gmO/7AjVS+yrSjlorgbs6wFhd0O38rj97bR4phrGipkNFFNOjq
	09v7fCvGcf5PHHRGjoSSjhR2ExtpKqotiPhtdCgiXg4AGKa93OXTyH+5jsv9C32JjOFfeR29gv9
	63AaEEbUoJs4Bfxx2caGUpGIFgx8rMinFqdSdSA5rvtqOokcMOYru9RzAjRXzNh8ClBUgEihiWU
	dqwWDGSeIoz6FSAY6fxxmxdmDrnp0Hh2fg6QINknkhQcVMgllBBeoxj7hWvBAfTzF9jLvzIi44G
	I6DiT5wLXnQJH+jBLYCnSnCOMaF16NtUbiBv3oBOM9cg==
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr934350c88.39.1797069956947;
        Sat, 12 Dec 2026 02:05:56 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:55 -0800 (PST)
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
Subject: [PATCH 18/30] ALSA: intel8x0: remove gameport reference from documentation
Date: Sat, 12 Dec 2026 02:02:23 -0800
Message-ID: <20261212100235.42454-19-enelsonmoore@gmail.com>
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
a reference to it from the intel8x0 sound driver's documentation.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index b4636e5199f4..1c075b89c208 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1300,9 +1300,8 @@ Note: the latest driver supports auto-detection of chip clock.
 if you still encounter too fast playback, specify the clock
 explicitly via the module option ``ac97_clock=41194``.
 
-Joystick/MIDI ports are not supported by this driver.  If your
-motherboard has these devices, use the ns558 or snd-mpu401
-modules, respectively.
+MIDI ports are not supported by this driver.  If your
+motherboard has one, use the snd-mpu401 module.
 
 The power-management is supported.
 
-- 
2.43.0

