Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378252;
	b=XQ+mvHc3PiRBXRvzE8R7UoQB8gYtWWi3vpxWmJ64EgKcvyaLKjg8ickffCZ0+BuHhFOw
	 ZSc6ojGka2xs9sq/SNHZxwOZlMhkmUhZqI5sB5B+9tkA5+NVe2azZcdYZVoj+PAH7Ivvr
	 UXvGNrPuEvwy/kYiLYfR3U0PXnp31ZP8vPS0a4yxxi6Gh3CNGkQl9Z4ULO60dTek/lz3M
	 ZKN0XYK6SjA3GSj3Lq3MjWU/2oNPxXB4SAk/gxqGcQ3B6q7/dpVSfMc2akStksWvRQRlk
	 8becw0BwhQ7tfO2ONOAfst5fMKcq4jH3cXOH8dqS7Lmb457v124JHL6smGngLRTD9lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378252;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L3FnQL/7ZOAxyIYfORkD0VIU5T2D7cEGh9dhdVQlgmU=;
	b=bfeQgD3dSxtcDjxfc8M0H7X0cZtrOF86d/OEw6ME4kHdh68lisEUmcWKR5D8Qaki29ny
	 0uNzfsiuWbzCeYYVMaLG2kdCMnK1t4ZbuHtbfNNPDMUFHSOzrl3o+H4NvoucOpo0DqMnd
	 edDV3S02558SVSfUKLvKA2DMhl3IhSehZzaxjQtnHEPtE2rcEQci8Q2GhxfouP2nUlEYa
	 vxhZpi4OGPtM/Zx1qz482A2RFc7VztJf6Kukjbx3+FdJXK11vqaNKUEN/Tz6xIjVOzm2I
	 4jFybuvl6FJijaNVfbc2LwrKeFNxRoCn0iorhGTXtZvGybzMeWvnAyeMesflLNE6nzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tmY84ZIg;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D063606A330;
	Fri,  4 Dec 2026 09:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D063606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tmY84ZIg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=tmY84ZIg1l6S0SxCUiHw7P8691zvCnkqhwUSTmLEshuqJx+0KqnHuSb3kIvyEU/w3sbQJQbOuyqEX
	 wgOx+c4JOhfx/sm2eNB2WMatHXDmTt/uL8AdRDDvDczJgtfMzoCO/PsTvZV+axp4feSxewoZlmWjI3
	 yt+mkmRwI/hAQ25I=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b128e87f29-46002;
	Fri, 04 Dec 2026 17:57:28 +0800 (CST)
X-RM-TRANSID:2ee86b128e87f29-46002
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181454368174 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b128e859b6-94c34;
	Fri, 04 Dec 2026 17:57:28 +0800 (CST)
X-RM-TRANSID:2ee46b128e859b6-94c34
From: zhangjiao2 <zhangjiao2@cmss.chinamobile.com>
To: deller@gmx.de
Cc: James.Bottomley@HansenPartnership.com,
	linux-parisc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhang jiao <zhangjiao2@cmss.chinamobile.com>
Subject: [PATCH] parisc: fix race in iosapic_unmask_irq() missing spinlock
Date: Fri,  4 Dec 2026 17:57:22 +0800
Message-ID: <20261204095722.1909-1-zhangjiao2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

From: zhang jiao <zhangjiao2@cmss.chinamobile.com>

iosapic_unmask_irq() performs an IRDT entry write via
iosapic_set_irt_data() + iosapic_wr_irt_entry() without holding
iosapic_lock, while both iosapic_mask_irq() and
iosapic_set_affinity_irq() correctly hold the lock during similar
read-modify-write operations on the same hardware register.

This creates a race condition where iosapic_unmask_irq() can interleave
its two 32-bit writes to the IRDT entry with writes from a concurrent
set_affinity call, producing a corrupted hardware entry.

Add the missing spin_lock_irqsave/spin_unlock_irqrestore pair around
the IRDT write, matching the pattern used by the mask and set_affinity
callbacks.

Signed-off-by: zhang jiao <zhangjiao2@cmss.chinamobile.com>
---
 drivers/parisc/iosapic.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/parisc/iosapic.c b/drivers/parisc/iosapic.c
index 035c996e3ca9..7a44e198f299 100644
--- a/drivers/parisc/iosapic.c
+++ b/drivers/parisc/iosapic.c
@@ -606,14 +606,17 @@ static void iosapic_mask_irq(struct irq_data *d)
 
 static void iosapic_unmask_irq(struct irq_data *d)
 {
+	unsigned long flags;
 	struct vector_info *vi = irq_data_get_irq_chip_data(d);
 	u32 d0, d1;
 
 	/* data is initialized by fixup_irq */
 	WARN_ON(vi->txn_irq  == 0);
 
+	spin_lock_irqsave(&iosapic_lock, flags);
 	iosapic_set_irt_data(vi, &d0, &d1);
 	iosapic_wr_irt_entry(vi, d0, d1);
+	spin_unlock_irqrestore(&iosapic_lock, flags);
 
 #ifdef DEBUG_IOSAPIC_IRT
 {
-- 
2.33.0



