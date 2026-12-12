Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070043;
	b=likQO0A9h8m4CgBLYzLS75QHHNKGCi0WALMNWm/SqzSx06H17490vKgHeO0nhJ9lj1QD
	 Q4WbWqf+Wrf536Pw9oZoQ2q2GDsJHzRclUco4/0Y1kzphK8mGeN47sMTV6rRcD62tHcG9
	 ZPpEGyVoXFpLOndJqMp90ziGdFk4wtPKFQDdZVcye8jXnzsz376arpjvFbfRaW7hnSPha
	 yOBIrG4yTMXOFvQFbAYDDjAnHvqy/+XjKV/1Q8pbcRB2dk1aHcqsC0sjj7/SOAdWevQup
	 PALzNLWhCumge8vGLM/EJ30vk60apthGORJIpV1RhXis+/dBQddhfhTqvU38eFO6QCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
	b=uAYTOHWc5B5Mnixz1hha8o3nLx/MM6InZtevxB7M3aZTOW/44gP3+fiYINuioiilbj1Q
	 TyqwXiK0yOSxjREVxZOJBgelZfFTh15oPXOM8+164JUbe/xl7ib2c1ft6lednlRF6+98z
	 oQy/gLGF0/MR+sYFN6MAtt4YJClQlRMFNX4/n7ADnpCNUAwVk/TRSPq89LB39+VqhuO/Q
	 eYPVIxBEZqfzOZndojEanp9iWvv1O0wRz1oFQbJZ5JWwP7f6RaX+KfHIcKWu8ACRxBo//
	 TDBRhWTJDcPZJ0RUi8vUUK6/dxhidX+qhzEShSkza4/+3X2NhFZRndGZ1YLdZCC3C0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8F3606A33A
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8F3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso1267529eec.1
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070042; x=1797674842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=B7cBdYTq/AQjMGgjt+g2L4lhm7Y3Ji+NS0Qg9+hszz3YpnHvsoZNsaPGOG9B4rgrIv
         DDDyMjxBZZsP6eeEKLPpA8RGweT+CkBz9b8RGaqkRT9kcLZT6mPj+DkHb7HiHXqEz7jy
         COtOCIXa/UGjam711aC7rz+t0pog/iiRd7FPSOCLOgWmJ4xexbUzJNccro4b8Dt2qAis
         E21ZPdSmi97dBlL4iJgU9v45ZcOkPRIMznJ3q1EFB6MVA96cQoT5TGCLdHpf1zF9AImb
         qCZdOWNjuRpCsUb/YvcIn73J+cvbjAxKz3ZUyGr5ChonoNE+DSWu+G1aHqSwgHEnvEdb
         vyRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070042; x=1797674842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=mt+j5fgYnht95zALzWdVo1zqUyuuo9O3e08nZVZrSEzfZuHwilu3q4nAiPz6KqdJJ3
         45LYHZXbrR5duein4enGeCSmkefSnxpHTPMf8BMM8Ndv5Vz6NJ7aVwYZBnGhAAugCEK5
         3PF/XnG2zCo7qBlJCzRLrGeMpcYW1cDvDzyGdPd4ijTafXqoUoVMRyNRAkuk/ySGVZ4Q
         mPGuiYME+LAkoSyx+sKlCp3i58Vmx/ULZYou7Oy+5n4J/9UzaTBkC+0XcP9yWTiSHcjQ
         0ZXKwGzm5tesF4Y9IFXV41kNpXsqd2jqjXCe+ZFIh3K9euk6CZJZ4iGHi399CCTCKald
         /7fw==
X-Forwarded-Encrypted: i=1; AL+hErEJpQor9CZrX2zQw8Rm/GYnQGqTaVwPQrPNZRGdde0rCQOeyedFpaO1yEH8W1Twl2oXAoQiSY9PVE4HA+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tQ2pA3RIif5d5FkkoYfFfH5oIdT/TqgxoVRk8bnXziv8XGmQ9
	Bm9IV6iCGSJR582qB8NgX+OMmaBPnENZQiH7BNamb0eP/jn14kaqiV5T
X-Gm-Gg: AZFdTZfZ5LOD8pSxawmGfimuS3mDhrAYofd+UAUH2SuljavkF+Hghlc3J6LsFrKLbNX
	lU05byqxm6NCZ/PsriB/ByAAaAvKdQNRY3L3dDJ2FhYw9Wt+Ypb64oSIA2PgJT8AKQaJAhQj6qx
	W5YqrY6oJKyUOap9EJE1m4LemHlMl1WmEbDO9wu0HPjRw1jseDwAalBpu/wFBMGUOg4FqZSi4bp
	GFHvhsq3PlUeKSPGhhEr31oq7eHXslwYUnImAwHwPryIAnrAD6+fhxdwUYWIto69TDTTU36WAei
	F38p0DkZwdbU9xCUNWfeinefxeeYFgPEAsjWl2fag9fx01/zsPXj26Ni5NEguQ8STHdhue14fmD
	DLi12Fjesv1XzwZdjB/LhBzyrvu5IAgWA+QZsV7OsGxK/jiVRH/YEQCGRDAuJ3PH9Nq+2kSux36
	+8WwNctc5ox9I4Foiqc74ndUrc3axl1iUK1c3/i6NYq02eZs90LNTP5UHF/x7fouJBIo6LmrNiV
	saKWLhyK6g9uj3mll3oseerC1UuSbNBJlk1L5S47uTbfvQE4FO4oguxrYZglpmwD5osRFOhz/np
	KjSriV2vQLiMYq8I5R2b0qPFm25FFyF3ZjDeoUyY8ZYelBC6JkYi7kv0Xwftmj/EgpiOF9M21vm
	1QC0k/WTA+wb6k1cTcbVm1ZB1IrHoaWYTV9OSB/GRlfKawekhkBxA2Uw9J/cdBbuQ7UnH7mGWjp
	FB5Ki02ftM1vzQLsoFf+k=
X-Received: by 2002:a05:7022:299:10b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b62532bce7mr312512c88.24.1797070041813;
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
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
Subject: [PATCH 27/30] ALSA: remove gameport-related code from <sound/core.h>
Date: Sat, 12 Dec 2026 02:02:32 -0800
Message-ID: <20261212100235.42454-28-enelsonmoore@gmail.com>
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

Now that gameport support has been removed from all ALSA drivers,
remove all gameport-related code from <sound/core.h>.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 include/sound/core.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d6584967fd49..05ece5b91f52 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -411,13 +411,6 @@ void release_and_free_resource(struct resource *res);
 
 #define SNDRV_OSS_VERSION         ((3<<16)|(8<<8)|(1<<4)|(0))	/* 3.8.1a */
 
-/* for easier backward-porting */
-#if IS_ENABLED(CONFIG_GAMEPORT)
-#define gameport_set_dev_parent(gp,xdev) ((gp)->dev.parent = (xdev))
-#define gameport_set_port_data(gp,r) ((gp)->port_data = (r))
-#define gameport_get_port_data(gp) (gp)->port_data
-#endif
-
 /* PCI quirk list helper */
 struct snd_pci_quirk {
 	unsigned short subvendor;	/* PCI subvendor ID */
-- 
2.43.0

