Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377981;
	b=PS0Y3tYXSP5Yj9vDx2iJr6NFWTOMQmQd22LMC1NOzrHhkwBCVSXx6++GLuNutUCnLii8
	 MM+vH06EA7W7OM8iPHfdBry8X43SOjwLaF7kJm9Sf5PHzT3bWhkw8yYs/Y9yOw+4JJgjM
	 CuADx08VYTNKa6i5FaqHMODtq0Uq9cIOugq+2pIr2WEO0vgMb2u37CCjsiZjDFbUzOBrL
	 n78iFZwrB7bye6xR4wClTTFA/AJTSuh+09JVLHtHAIS47OGT4HZnSp8fNNkjLOHsHKKWR
	 +CfTCsLqXFiHPX56KR/0xSnYzqz4HqDk6VwaR06pMwGN9sEnfw2KljoTl+RY0tEhvFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377981;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2PBoXgrQYiHu0EzGUT1pOaHGEiABsFLl7DRox/xgVQo=;
	b=N45uFumGTBsrl0s8cXe+YLV3R3MTSVHFXwM9Quh66f5DGaUn2XJM5ZWnrvflfegRUX5b
	 cTMp06R/bgs+YefM9U3+GROopUnj+hX3p/8xa+X+S/gh4uZCQgYHthfn6BNMbpD8+5lfd
	 fXazdL48j0xdHh/zvez/AnOLW9krampY+KEKquQTKaoAwJmWzMMUOOKmgd0kNOzL6WpGA
	 VPEL7CYkyicI9Lab7VkpMH1vjfSFbvlv+QRZHzy9+QxseDeCXak1XBuWWSxr4Nc1QhX9y
	 WoBqPmB4eHLSi4Rtunwb21keU4lODz9d3v5huXpkaoDlRYz5Jm0pgQyO8eAFflwrnhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=HxfxGEB+;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67A3E606A680;
	Fri,  4 Dec 2026 09:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A3E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=HxfxGEB+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=HxfxGEB+xk3+FbZXjqwsU4k/GkwymrmyfJckTbT2yJBvJrPw9i9yD9XY3rGMsJSd/9bHPlmzIdrmz
	 J5QzSzoEt9hqn6rUp/5qdaC5WQ2En8TcGEGpvxdaY9WycoiW79YgkZabawwDFK0+GX/xNuYLcMxtt2
	 ND7WPXtqkwklXFKA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b128d76035-71a0e;
	Fri, 04 Dec 2026 17:52:58 +0800 (CST)
X-RM-TRANSID:2ee36b128d76035-71a0e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181454368174 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b128d76f7d-98c11;
	Fri, 04 Dec 2026 17:52:58 +0800 (CST)
X-RM-TRANSID:2ee36b128d76f7d-98c11
From: zhangjiao2 <zhangjiao2@cmss.chinamobile.com>
To: deller@gmx.de
Cc: James.Bottomley@HansenPartnership.com,
	linux-parisc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	trivial@kernel.org,
	zhang jiao <zhangjiao2@cmss.chinamobile.com>
Subject: [PATCH] parisc: fix lmmio_space resource leak in eisa_probe() error path
Date: Fri,  4 Dec 2026 17:52:50 +0800
Message-ID: <20261204095251.1835-1-zhangjiao2@cmss.chinamobile.com>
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

The error recovery path in eisa_probe() only releases io_space but not
lmmio_space, which was acquired earlier via ccio_request_resource() at
line 310. The error_release label is reached via three paths:

1. request_irq() failure (goto error_release)
2. ioremap() failure (goto error_free_irq, falls to error_release)
3. eisa_root_register() failure (goto error_iounmap, falls through to
   error_free_irq then error_release)

In all cases, lmmio_space remains held but never released, causing a
resource leak.

Fix by adding release_resource(&eisa_dev.hba.lmmio_space) to the error
cleanup path.

Signed-off-by: zhang jiao <zhangjiao2@cmss.chinamobile.com>
---
 drivers/parisc/eisa.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/parisc/eisa.c b/drivers/parisc/eisa.c
index ce0c75dbf2d2..53a7621ab5ff 100644
--- a/drivers/parisc/eisa.c
+++ b/drivers/parisc/eisa.c
@@ -383,6 +383,7 @@ static int __init eisa_probe(struct parisc_device *dev)
 	free_irq(dev->irq, &eisa_dev);
 error_release:
 	release_resource(&eisa_dev.hba.io_space);
+	release_resource(&eisa_dev.hba.lmmio_space);
 	return result;
 }
 
-- 
2.33.0



