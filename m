Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069799;
	b=Ko6FzUdtvhiLn22Ui+SarYPasbtqR1Fuybn1ceZaFmHuOXwH63eIKgXWDsVJoqM18dkz
	 3y8NyumQaJ1LeKJUWRaD5w/tiyub3gDCcE3JG0h1aaZmQPBCKWrWzM8u7gpgBI8uEWVpY
	 U26vPv4NdsFVl0eSWacaCZe+URfLj+Pwayh3h5/xEc3WrRFyU9Px0T7f99iq3Gwpx5u8E
	 K+A0p7qM6+aAjrmoHt302yoqnjhEDE/jukRxkMyhb3CDZw/dC/B0uRofZkvLbsd6IwAeY
	 pKpOmHmybhGGuJuSRMVWE3KtcdAtRJo6v1yTokv1gdaF+IqiEhCsJLfYOLJ2wZjNBcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
	b=e2JKX3KT28vaTYzngxjk3IUfuVHMQQkODtBS5ameW9QZS5P2uF9o33sPUWGjZ6/ejng7
	 dAQdAseUqCCK3OhWh+IxxTb4DkJi6xTLPeAPbCHaXR2v9bG+89X9Vlm4hyRem2otdIAtZ
	 1uCW+p0d5JU4zqfouwZhXgXDbz/6AHWrp/h4RaZ0MaZXoX0wXphJ1U9NsvK+iaJ0EJXh4
	 2iRk5KsYHunrIKnF7Y3H3esDBKhI8iFKNNcBKvlkE9nHomrghum8x1ZGF4W2VR5jec89a
	 oRvm3+IwssLRD+0rmmXL3lGiGehgBEBSTZZzomV+Q8k4JIznfQpEyWUpIdlFleHF+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8360606A32C
	for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 10:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8360606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so481050eec.0
        for <linux-parisc@vger.kernel.org>; Sat, 12 Dec 2026 02:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069798; x=1797674598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=wO3dUYfUTBDrmti44shvnGdfoE91i9oNGU1hqKYAwAQ2iXLYtfznJ0i/bH1rGx5oVh
         zpKit5RuZBnfJBY3mpbx0Y0yV5fFiqw7D22teE0YrwgIrl/ZUlxRz/hTmmLxGmX/mVTS
         vRXjiYFvdHWyli+FwG+hrDpnLKLVocnwaAs7Tq2F6chJZefnL5mG/zjeNQLi2Okfwxpd
         uudTwmIsPz1Ys0yqXCWdAdDc1r9gJR9Y+CgRZrkHijt84dN7C4lVgVzMGWfpEeDYWjyD
         ncM/KrWA3iQqIrgzDwna9tiqcsm+1LHCLxpR3yjG3vdYEHopeBVGkCgxHaUG5DL6Jlv1
         xUXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069798; x=1797674598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=d+okEvJbQJ8ZDg6HxGvglEKYcESG9PXoU+1sfKRd3gBf4ZC4KZ3M5q0i1Kk8DmoBbk
         uJDh58YjzmeVsS1UqZNzao4PSL555ckYyiN3ngFtN4Mh8bmTfEXTsHR+osSuCjqoboVM
         5LIGLUv2Uck1esXFzTRiYNHLDsc/MmKgjUnNN2Rmb7z5dVhN7Aak/I3b9AVpUH9PKN1H
         psmqznBsQFh4RVd2vQaHnOawjcLHsMyWDkMVGfB2hyBPRTIcPzHZ5JMKObpjBCYsJ5Vf
         3sAHRr5F0cTAuWA2lyijVdQXjh1xUYK8WjED704HZw1IBJRyDm3Xa/l82i9Q9kW6UuDQ
         AyeQ==
X-Forwarded-Encrypted: i=1; AL+hErE9Eaff7021Aj2TUGsMT6RU2DS/nOSh1U7eBtF2plC3ujGC5uHKjjyJqPubqTK1hYPQhy8Rze8omgnj5ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uEedVSfR6iCiOT4RLwjCr7qCJfqcrkgRmsFgN1l1YCbfyKwRfcc
	8KFdlf44nDlLnccP1eZMDLxlZQetKuX4PpFQ0Aq14GleH4NuTepMcz5I
X-Gm-Gg: AZFdTZcpzsPD0OhMcgBwstdUd+l5MnfMODe1Xx7JT5fogHjDeokIf0kFQA+HaoB4v+K
	LVUrMzMiGGvjb00q9gQM138trIWAFwD7eukXyBWw9V706KCtzANuXkcUFbKFWe4H/FNAEM1dpeE
	oEoqycv+7Piy26OcLKrMrJ40NyQdNwH5aD+0pjazr3HQqoaC9tUazUd9KsrNAeNamrCMve+ZuHc
	MCkECIqHtCMRqYKsr1OR7ZSApdO8CuYXd/oSAqk8GA8/rkm5qUuNK+sUhTexpAEY3KcYXHJUnqZ
	7sweQsymEyUGJMbaTlzNCik42ztyGBTfIl/xZOMWPpdF4ut7tJuGz5LUkcVhWVj+4fX4t7ONXCT
	efEDXwtpyJH6O2wQcLObNJHLinCvjiEtmpdOz3G5vtEtfq0CCmw97oLBGA0goXkyM4BIlyLEwZk
	/9tv5cnAsDKgc3K3desdTxH7yHxvzAqfLkY8vY/ZKziW0434AItNoBQAjISUnb0rQMj+QBcPyRX
	962ZcMaYGp9apEO5mvn2WOzAqCzczfdxb2LjrCuZqOCjQYxz8swPlrnMuOTPsmfrwGqMyMlJa6e
	9+0WidsqiquIMqHk+RLiM6qoU+NeTUXqtFoy6ulN3HBCNjg1GFFgYNaVHUvMjk/vYBtJ2aAkeS6
	MW5FeTFH9aR7aCYoFEyF4QW7YptWD2NzCUViryOl7x2zt8hkETA1qozSS7aHeLUlrUztvxMCNog
	olzrVTquWQu98+qYSEQH8=
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr514269eec.10.1797069797911;
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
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
Subject: [PATCH 02/30] ALSA: als300: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:07 -0800
Message-ID: <20261212100235.42454-3-enelsonmoore@gmail.com>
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
it from the als300 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/als300.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/als300.c b/sound/pci/als300.c
index 5832f4d38c4e..caa77308c275 100644
--- a/sound/pci/als300.c
+++ b/sound/pci/als300.c
@@ -5,7 +5,6 @@
  *
  *  TODO
  *  4 channel playback for ALS300+
- *  gameport
  *  mpu401
  *  opl3
  *
-- 
2.43.0

