Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377263;
	b=3xwbkJCI+RNpoS8Yy/5w5Ou6FMS3rpjFFZaQJWsHnzkUzIFansLJbhSj1G2TYyyWXhvT
	 lbPGF01xPLxUIi6+i9ouNWipNmYeFYR/xlpZBSnwNSWK9Q9Y+NIE7/YG5kS61OrU/1yZT
	 GtqxDlJNb7XVtsCBJoXiB2UppwqYH0D7LA/LmtcHp5T8spRIE3DG8YQuJYBqRw5Q0F2vB
	 UkWRYpythjfxwcFS3IA/TBAqeOzjRkpqMY3f+zccSYDw5KAInjrK3BQZfexJDrNd5rL8I
	 LbdAU28Y2TX/Emcum2LmJ3OO3fliO2XXQrGfSewL1F62/w6MRLbpGFiz6KjL0gNDoUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377263;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g0EEP2kNoJqab0Kbu4ApVqanKdEZy2Z0o4UnbsJNMHM=;
	b=tH7ZJFotKrcaChoEx2YF594pEikmZel7aC5ftTTKt2YmQZdNUzTubQlQoxQf0k7nY/26
	 hbTeSw287AEBrFTN7LnIt1lNwrnzyT+neMHpUzYm//HbhwV7IqdfYLASHrOtn5EZNJtO9
	 jjXFDL/a7DKD+aOknxdyhb2IA1Wc2KXNSxD+WJ4YgPmKl1AUBeHfbQRx5euGSxl3M/Hi8
	 SS0NVa6h1fsuWxL6NadtIPOXtJ9H1f13TtjTwShpMHfSpU3xO5S+Gd9gbT9ib3fwHr/T6
	 COWzZgzzfFIpnLmA/fNOstHQX6RjIaTjAx0s2OGHn0AY37tUKPzTPsY9mNBxx4DO+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=hgN25Ovt;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F6A2606A32C;
	Fri,  4 Dec 2026 09:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6A2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=hgN25Ovt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=hgN25OvtYhq5G6BcJTE48rYE+aTHd7D/3ImMXLQ1Tv3yxOKTShvi0cigC8bJNIkTuGGvY1UQY+hKk
	 e0C/P0kb+w5kZRICwTyWH/NR33XWPP4DTUYdTuO+zKs+dcDQY4s19BsGUsOLwOgOe5ESYZk75sKMCV
	 ZGaBnXbMIsF/pE4o=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b128aa90fb-a25f4;
	Fri, 04 Dec 2026 17:40:57 +0800 (CST)
X-RM-TRANSID:2ee56b128aa90fb-a25f4
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181454368174 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b128aa2fdf-94338;
	Fri, 04 Dec 2026 17:40:57 +0800 (CST)
X-RM-TRANSID:2ee16b128aa2fdf-94338
From: zhangjiao2 <zhangjiao2@cmss.chinamobile.com>
To: deller@gmx.de
Cc: James.Bottomley@HansenPartnership.com,
	linux-parisc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	trivial@kernel.org,
	zhang jiao <zhangjiao2@cmss.chinamobile.com>
Subject: [PATCH] parisc: fix incorrect resource flags assignment in eisa_probe()
Date: Fri,  4 Dec 2026 17:40:44 +0800
Message-ID: <20261204094045.1766-1-zhangjiao2@cmss.chinamobile.com>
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

The eisa_probe() function has a copy-paste error on line 318 where
lmmio_space.flags is incorrectly set to IORESOURCE_IO instead of
io_space.flags. This results in:

1. lmmio_space.flags being overwritten from the correct
   IORESOURCE_MEM to IORESOURCE_IO.
2. io_space.flags remaining uninitialized (0), causing the
   request_resource(&ioport_resource, ...) call to operate on an
   io_space resource with incorrect flags.

Fix by assigning IORESOURCE_IO to the correct io_space.flags field.

Signed-off-by: zhang jiao <zhangjiao2@cmss.chinamobile.com>
---
 drivers/parisc/eisa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/parisc/eisa.c b/drivers/parisc/eisa.c
index b5b5413bfd1e..ce0c75dbf2d2 100644
--- a/drivers/parisc/eisa.c
+++ b/drivers/parisc/eisa.c
@@ -315,7 +315,7 @@ static int __init eisa_probe(struct parisc_device *dev)
 	eisa_dev.hba.io_space.name = "EISA";
 	eisa_dev.hba.io_space.start = 0;
 	eisa_dev.hba.io_space.end = 0xffff;
-	eisa_dev.hba.lmmio_space.flags = IORESOURCE_IO;
+	eisa_dev.hba.io_space.flags = IORESOURCE_IO;
 	result = request_resource(&ioport_resource, &eisa_dev.hba.io_space);
 	if (result < 0) {
 		printk(KERN_ERR "EISA: failed to claim EISA Bus port space!\n");
-- 
2.33.0



