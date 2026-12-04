Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378233;
	b=CBWvZ5Y8vSp3jI8hC+YX2FNA+m5fvnX6R0XlKpiELtTyNedjh119fT7OnqbdJEjdqeX9
	 wyrBx1sr1NIv8Uyqg9DcWoH4d4+aPhvrhqHFUeahtw+j4j1fpyYv5sxRkFSyMF6IDDxv+
	 R4KE2Kp8WMNKU3O/PcrTrs/qqFUsgH17Trse0816kpN2c9eBessAiLsFmDIlV3oNozL+S
	 RnV3xzLn0IN/Oo1bsNrzLOSn4jcXQ0HmvDCnerKx6bOEd96DD1K8nWIiirVbAoKyBMxgn
	 J/HUiabu+mYcX9b+4kcw/smK1RTEKsJHQBztTlCzX/zUJ0ISxwhRI+SEGdnioJfxZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378233;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hx/ecnkVYjDbtfXxNWHfKzoVZh6/+BfBnDuQzqy6Yi0=;
	b=Z4j796KcXcUl/e+Htdj9oKttw1csQunKhWcmpq3i8UMkk5RaVmmlHW+80YEPQeLhYbKD
	 2QJcXAZ4rD17zcsr66aekPZik689Owoo6GN2Yhc1RTQsjUM33WmxzSZe2CJ8hx3ZyD4l6
	 rOr+w3WUXYuDCdYTList7YtbwVz21yF4+OEvkF8LdLtKx7X24V1Fh5ZTZ66jd6A4t0IaL
	 bSTQrwt8eEGsWtMLiXpm6GMrMIAecWErbS2Do2B2ibe1Bx/lYhkJonb+rlKB2CJKHnHt+
	 wiJQ688z5aBZUSLGxxEs/uA3KwbwRA/tq6i8nLWFPq+d1X9tN2ltl2uKMVAxvHqsJpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=L7vsPPja;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95D80606A32C;
	Fri,  4 Dec 2026 09:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D80606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=L7vsPPja
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=L7vsPPjaxeHiWljPFwtYobSzkYEr9rOMREd63nnqtFA44RAjjaevjq0zwgjMrtMqI1e4nNiDRt7Dt
	 Dnac6OoIt+F6PPVpYtUT3ZcK8BvgMCwFSp2p7IwOJ0Jvp1hzOvLsP9WQF1TEG/Ck+qESl3ja7R/caN
	 GGdOsHLoKG/o01WY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b128e74061-e204e;
	Fri, 04 Dec 2026 17:57:08 +0800 (CST)
X-RM-TRANSID:2ee26b128e74061-e204e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181454368174 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b128e711fc-98e9a;
	Fri, 04 Dec 2026 17:57:08 +0800 (CST)
X-RM-TRANSID:2ee36b128e711fc-98e9a
From: zhangjiao2 <zhangjiao2@cmss.chinamobile.com>
To: deller@gmx.de
Cc: James.Bottomley@HansenPartnership.com,
	linux-parisc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhang jiao <zhangjiao2@cmss.chinamobile.com>
Subject: [PATCH] parisc: fix NULL pointer dereference in ccio_cujo20_fixup()
Date: Fri,  4 Dec 2026 17:57:02 +0800
Message-ID: <20261204095703.1889-1-zhangjiao2@cmss.chinamobile.com>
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

ccio_get_iommu() can return NULL if the parent IOA device is not found
or is not registered in the ioc_list. ccio_cujo20_fixup() dereferences
the returned ioc pointer without checking for NULL, leading to a kernel
crash on systems where the IOMMU lookup fails during the Cujo 2.0 bug
workaround.

Add a NULL check and return early if the IOMMU is not found.

Signed-off-by: zhang jiao <zhangjiao2@cmss.chinamobile.com>
---
 drivers/parisc/ccio-dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/parisc/ccio-dma.c b/drivers/parisc/ccio-dma.c
index a85efc41ce27..2a941258fb4c 100644
--- a/drivers/parisc/ccio-dma.c
+++ b/drivers/parisc/ccio-dma.c
@@ -1163,6 +1163,9 @@ void __init ccio_cujo20_fixup(struct parisc_device *cujo, u32 iovp)
 	struct ioc *ioc = ccio_get_iommu(dev);
 	u8 *res_ptr;
 
+	if (!ioc)
+		return;
+
 	ioc->cujo20_bug = 1;
 	res_ptr = ioc->res_map;
 	idx = PDIR_INDEX(iovp) >> 3;
-- 
2.33.0



