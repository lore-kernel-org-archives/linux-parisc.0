Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810816;
	b=lEzO2sQbJuQdYxBOhNcVJVbYaEE8AFBM1QS7pO7mnPu7hivfXgeJ9I8Q1uQz/hCuPooM
	 HHeFchBfRuv91PdtAd00uaHsBpBuSp2nuolXohTbEfbS0N/tXiR+6OhDthiXHPZiBWOB1
	 8QZ1gp4+1w++wx4JX/sUdOoqcKEory+do6Zc8Prbf3hl9hmdD/eA1FOJw6ho3pR4cftkn
	 XFKv+dwuY6DUeRCPptbGRHtdqJsNSHIkX3no/0cJzMWIfPC+fN4T87WPn/V5blHRYf7DG
	 ++DXSwnoJtG3Z+RXgB2RFzjuTNhVDLPbTqNalStoQQ1Hz27wgLSSY0NEiR7hrfB4HHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810816;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=CGMkaPTd0DEPO7qkgnhNCzYAI3WfU+MYCvCcJWSjq6Y=;
	b=qrJU2iwqr8tuMDbyZHM95SwT0YzRqwm3VLWiX7WV5DeGaNkw/byjsYFSTgoA+EMvaJLe
	 iW8T68n2b/EHLpbXrNAsXpQfH2ka6RzuUjVkwoi1Z/vIrAZPgG7F/kQG8Nu9fXS2p1GP9
	 p9JsKasB74hVbaEH7nUbfX5EHoiZhiMvOUiIxwfO+uaKnku5BTuZJDOpWQ8I+xJJbbKcB
	 ugKKerbQ8jrYHD78ogV1x3uLyRrd/U2Maa5IvGBc/TbtE7ZEbwPzIz/Hgd2+CHDZcoW2C
	 3TWV+S82j4zM4OSpfvvjrCk6THof/xiZVogjWWbCp8btpuzPHniCfbGfLS+Rtu4bCFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=lXDu5Mzo;
	arc=none smtp.remote-ip=54.240.8.242
Received: from a8-242.smtp-out.amazonses.com (a8-242.smtp-out.amazonses.com [54.240.8.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB16606A32D
	for <linux-parisc@vger.kernel.org>; Wed,  9 Dec 2026 10:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=lXDu5Mzo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810815;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=CGMkaPTd0DEPO7qkgnhNCzYAI3WfU+MYCvCcJWSjq6Y=;
	b=lXDu5MzoLRpG5FFQnpbP2oCpuxK+hfXWVamEtOqfrWpgCkS9j6nGJkAYzk4PJagr
	q46rNbMXJE+Jqn8GiRijT87JHNH5lx+7hWeU2YAcJEuwFBNgrqkREYfbMjQmgKDmAWS
	wB+/9VEz7dl4yh/QTOuS8QeaejMbEcFBtcFFDvvA=
From: Customer Billing <support@mslogicmx.net>
To: linux-parisc@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8C?=
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a45376c-b0961017-bdf8-437b-88bc-2f811964ee88-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:06:55 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.242

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8D
