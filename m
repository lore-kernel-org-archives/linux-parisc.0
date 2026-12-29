Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.10.9.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550290;
	b=YQ9VGKCA/3QCzvbgbI7iFGe6J/8qEmUWiFOXibPWMlciPAIyGkbty0pAtR2kCAdaPczb
	 Umm1EXVPEaB0DLN9p9hx3xU57/+oQCOvG07YsvmKMTgd8tsT/7giZUJT+iUwp4ZJ3n10y
	 B3CVt9rnsxmXvLbvpe8ok99HPUwkGjQ9niNQlmbCRr8ptDo/J/1nFmVMx5H/0SM2cBmLn
	 z1k/8mOvBsBJ7OK8H4rlp/z8EtjQMhxIwkFfcn35WTjMF2CwF8XX6HDqkiwQCqL9LueDr
	 2xOJi0DI9AuncIV11+8KrkCMSZIQpWdrnHo+0p8kmh1yc749jJtsjLHtiQAT7YfUaUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550290;
	h=DMARC-Filter:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C9tDmNotOlcrcwNkIg3JQ5DBCUXtxV6gVCrqPZs+SXA=;
	b=VilzKkhyUJ30+kP6gRRVAtfSACQCFRtLgZvTdkm/1klv2uktsy/QClyHNA3LjtIPzZ7Q
	 Qg0jWhJ1OmM8lMqnAXD2eC61zrCoG8Vvr1RYVxAPgYbjuAj4mFpMxPDxjY93wG7r4iQpa
	 w1zerH0mrtJnLgAT2ZNxwE8j0SdVXF6lZpgLoK31pMOsoArRdx2sBQ86hUUMSnd/FIeKi
	 mWxTpna12SAWDw2gKdd7+OvaGkh3pVK+0LMLywv+ndiotO+vf2prG0HHwY7joH5dIABG3
	 tQdRdQ/xfegdltnKzgKWad0M9vj72B9ZDy0jO2FwhTCOS2cmwr6S5P7uIG5m47ewjGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manchmal.in-ulm.de;
	spf=pass smtp.mailfrom=manchmal.in-ulm.de;
	arc=none smtp.remote-ip=217.10.9.201
Received: from manchmal.in-ulm.de (manchmal.in-ulm.de [217.10.9.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913E3606A31F
	for <linux-parisc@vger.kernel.org>; Tue, 29 Dec 2026 13:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=manchmal.in-ulm.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manchmal.in-ulm.de
Date: Tue, 29 Dec 2026 14:17:59 +0100
From: Christoph Biedl <linux-kernel.bfrz@manchmal.in-ulm.de>
To: John David Anglin <dave.anglin@bell.net>
Cc: Helge Deller <deller@gmx.de>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	linux-parisc@vger.kernel.org
Subject: Re: [PATCH] parisc: uaccess: Avoid double evaluation of ptr in
 __get_user()
Message-ID: <1798550021@msgid.manchmal.in-ulm.de>
References: <axBc-vYxkagk890Y@mx3210.local>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axBc-vYxkagk890Y@mx3210.local>

John David Anglin wrote...

> parisc: uaccess: Avoid double evaluation of ptr in __get_user()
(...)
> Fixes: 89f686a0fb6e ("parisc: Revise __get_user() to probe user read access")

A late thank you for this. I had noticed issues a while ago when
jitterentropy-rngd, started in my initrd, would fail with

| jitterentropy-rngd - Error: Cannot write to /dev/random, failure: -14

Very brief checking lead to the above commit as the likely culprit but I
never found the time to verify and report. Seems I was not to only one
to notice a problem :)

Kind regards,

    Christoph
