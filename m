Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069791;
	b=GRA2QCwerzxvuNGaFj33Gv21Gz8cEKt+AF2I4HO/NAaEXpgKpeuXosu2Y4Os7nbeRd6l
	 8XrlL+0MOkNEN/K6Ja0oNP1X4vOMcaUxYllxQ9Ii14kj+35XjIb5wenBIvxoPnvUu7rLd
	 DSTah1SD+ED7uJTeKyuqvYqQsH0iTVTR2OEjCbdrUFljw31eLM5CgRad1ObOwEdBCe9c0
	 qLbtdcc1MDTLM+kDIlpt2EBVmnyXDYh7y88mLr+LIGApc8Zt9nsOjTuPcuyzVUxhROU3x
	 DfuaeOh+Tdh+tGfsqnXiljoOJXQxeFWGoYZ+Tj+XaVtJYfw+Q021OKdX8vonj/TlzMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
	b=AYmwdUZaHd0R5ONSb/2h1SJbJEWsGyLli3+P4LNU+wqf55hWJZfYjng5qi5Gac47ZXmi
	 e8Nf/s2OKWRnHwDJTd8BURv9aPmDyKmA/qO9CWX1qKTgVwtVU5xTESFtUU9realVxRL00
	 7QPik2LwHqKbiDHcNR+L484P+9cz9Jw1qW8kofjJrA0thHPXgIigLW6r3SjE8tEKJMtBs
	 cvNppxL97Bt/adGAspiLCmylwxO3AhNPa/iIy/8tjcqMBhhOcDO1F740/8eObHBWNTCRo
	 rVWSGQJWfMPy/5wsxAudS7xTb9PQ/99r1MYgJ0Q9W5SCkQNzDJhDeuUmMeUgRaCHblQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs;
	arc=none smtp.remote-ip=74.125.82.195
Received: from mail-dy1-f195.google.com (mail-dy1-f195.google.com [74.125.82.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3409C606A31A
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3409C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs
Received: by mail-dy1-f195.google.com with SMTP id 5a478bee46e88-386c336eab8so1468442eec.0
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069790; x=1797674590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=t86tdxVsUDjf3rMxe4p5UISHW6DyDQ0mFv8x6CuNKAXoKK83Jp0g3lGFcSZwihb2kP
         H9nZx3gqzkG5N6i3M1C/QVXvIFdxicU3zp2sLcavpuMYO5h5RXST4EHWTwgk/MW7SLov
         hgldU+51ZHWU/4DZgG+wSgCgqyXkEWel7GAfKEPxdlzpMH9BxV413h+wuYQjwTLYxFt0
         0t6OpdXBsOjjEBOfK5d84vc12PbqeZviU60SAyXzxaPsETiL3i9aj0tFLvlz44NMbWCn
         KfxxqEGF0FOVcJnguLcPJQ4N1CeGQNZSFnZaDgFQcAfu+4dBlD0UIeAZLR+bKVQEw9zI
         8D/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069790; x=1797674590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=ChOZe7wv4yBZGTdcfZy3GSRfOej90iWiG/PzMRhpwtQuwoNwgGvhP9iNbaTkqBIoCe
         2PkGB6qFkwQ/ACRz6hxttJhJa0sVLlImvYtDvQOGOdk3i89w5QGNtKKnrzh+LPeNs/Am
         9mNZDCS5wYw4dDOlp9b9w+aOkdkMSBXNTEuLV/+D4OHaBaU9OXk/0W4rc0Rojt4rpfw/
         wSEcYtlVdZleT1uq3mFFpAlXRR/+ejdaH2/j55swDm6Ol7tbow6frL8UJcYt+vRCLan9
         6qgct71gr3m3hVGuuVhm0t1/estz7Tck+Rih4dNYC+ZS0TteJ7wU6W0MvYocj0a9VYvC
         OyWg==
X-Forwarded-Encrypted: i=1; AL+hErEMzKlVhZzriAmz96PifTHRvceU7H1pZHQSMPBN6XpsujhwPahPgq8g1+0k8ZQi4ht2kxSGBTI9xIbw2o8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lcjlH8iFc59hyGernrCy0Wz7RENwC2YkhYZLRgiE6VTKMUrDl
	54x7k87M+EUJokWYd5bqJjcuBwAnb+BJ2l9nLMOmpPhlkDs3fpFztxHn
X-Gm-Gg: AZFdTZcIV+Z/elE3+2Ctffb9eud8ECclt4Jy5Qbh7SLXbYipZ6vwN2Exz62gyvYCjMR
	E5qKGgM13EhvsWDMvPeA7Px+BewZduk96dfP3taf7/+SqmZAJDtncO+9SkshTQx/69O12CVhhOY
	kBbXR7K1Z0rkxgGP8lDe7TXrPi1GCSloncgZ6mk0+FlvCoWxACK3GDZEcPpKwBJJxW7XojKbzVJ
	5lB87o1hQwlzG3YwvmK9JZ5Pt4ZGP1aJ3XP4svmr1PNn2zXVaDr+GMSnO6GfF+SOpPHc/rpLzoB
	Gwx3ZMwgGx7iregPUc6vxewd4DyF4Wp1NcMGRvZmIjic/kYZS5d8cOREtR3LutHDSOnRWNSHWIS
	13uksCGNOf1IUqDTiiZ9ccQbf6xV1v/g2Z1CZPEfG/Ih4qrMLQa57kFxcfEM/l2k4m9D6OHCRJV
	tGLHo+NEimsa+36DXLdDiSYNTx4jNLQi1LlIxIgVkLVjg9IiuTafLhVJkEeLEBOZUHvVMR19RiN
	Wgwi+up4WudHoSIeBT5HGJ4PdrjyhUauN7og+DYuaKEjjX/R0uGDSmOzcc1Gsyz/CUmHlRU1RYB
	5TpT2ywsYwsBx/1DpDE1fngpLiHoprKkDzAPEujHSlIKO8Xiz+YmcKWN5OOfXeaQ8nP6cCkv8tB
	CD2oL59zjvlMb0YzzqikWFIaNjC1TbX2AA8BGTabZh9fxTwPn/3PdYzH5GVRW5eyYqN2KAy8AjK
	m0P3X0dDQBOiEdAIinASo=
X-Received: by 2002:a05:701b:42c9:10b0:1b6:161f:b010 with SMTP id a92af1059eb24-1b621130870mr1194710c88.12.1797069790241;
        Sat, 12 Dec 2026 02:03:10 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:09 -0800 (PST)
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
Subject: [PATCH 01/30] ALSA: ad1889: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:06 -0800
Message-ID: <20261212100235.42454-2-enelsonmoore@gmail.com>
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
it from the ad1889 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/ad1889.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/ad1889.c b/sound/pci/ad1889.c
index 42a8fa3f4fdc..6a68eca01f3f 100644
--- a/sound/pci/ad1889.c
+++ b/sound/pci/ad1889.c
@@ -16,7 +16,6 @@
  *	Better AC97 support (VSR...)?
  *	PM support
  *	MIDI support
- *	Game Port support
  *	SG DMA support (this will need *a lot* of work)
  */
 
-- 
2.43.0

