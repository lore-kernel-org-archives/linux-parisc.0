Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.211.166.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795898978;
	b=S5O4FeOW0oKaKFrZG2f9TGu0AIg0AM3MiIb/piZlzpd6tcqbawnb4MtoBoPUIAW124dX
	 fsCKCZlZxfjknONQ8VE/rKpuN77TLUM6YqkcXTsvbQT/2eQNvzvtOBLiH5x6beLs9DbJq
	 bpnjZgXcewopjWQDKIda5Uee8dWzhV3BVwTyqTUj4pe24Qg51mbHvnyd7G+6zeO4pMuBW
	 te1k7diakVExJUp3EGaEnS7GKTmV+ZJ1oiJ+g0KRjjfrJ7ZlOPQcCPPeLXPAVQjp5yckh
	 8XpWAwkled250yxHNSR8G8fN2OSYVFmR1Ewwj8x+9+h40UCSAOw3FEJpfrRLj/gMYeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898978;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:Organization:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=KkoGDkA0TxG6RSQpVMqRAh53iWe2Vn+8Ct7e1z1IHhw=;
	b=G8UmFPNIwR786gClMLHQySoYTNhf6bxFjHKmvg3xVxIpyILSESSuK+JKmF1PqAFY0GvB
	 WnEfVKa4K5VOxQHn8ud9lz3uswsdKMwdzl/AOH1eeUFJGtkgzSgSZTCZMpVa2W8zGt+/J
	 ItMYP+CNQRyqtnl8+nzIRm5wI7I9SC37sPqyjWhS4n5hGE5MMXCs8aB6jck2yBZrYuwIh
	 vtoFKIYXPpHXb7ek+cQgkj6QBFJAkJKZOa5ITNNGKBc13+ZM2ERbh5vxjRw8k3a7gbFU0
	 KrdQQ7mYXTBNdVJMhAtKUvFgr+XnJ9FnH4ReNhrWPwLSG289w18F/F128wDP+0wxM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gentoo.org;
	spf=pass smtp.mailfrom=gentoo.org;
	arc=none smtp.remote-ip=140.211.166.183
Received: from smtp.gentoo.org (woodpecker.gentoo.org [140.211.166.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0950E606A31C
	for <linux-parisc@vger.kernel.org>; Sat, 28 Nov 2026 20:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0950E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gentoo.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gentoo.org
Received: from mop.sam.mop (unknown [IPv6:2001:8b0:19dc:dc5a::a1c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sam)
	by smtp.gentoo.org (Postfix) with ESMTPSA id BE578342AA9;
	Sat, 28 Nov 2026 20:49:36 +0000 (UTC)
From: Sam James <sam@gentoo.org>
To: Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>
Subject: Re: Clock issues
In-Reply-To: <cda1dc98-51f0-4a5c-b91d-509183a1e776@gmx.de>
Organization: Gentoo
References: <87pkxz79g6.fsf@gentoo.org> <875wzr77j2.fsf@gentoo.org>
	<cda1dc98-51f0-4a5c-b91d-509183a1e776@gmx.de>
User-Agent: mu4e 1.14.4; emacs 32.0.50
Date: Sat, 28 Nov 2026 20:49:30 +0000
Message-ID: <87ld6csmud.fsf@gentoo.org>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha512; protocol="application/pgp-signature"

--=-=-=
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Helge Deller <deller@gmx.de> writes:

> On 9/27/26 04:27, Sam James wrote:
>> Sam James <sam@gentoo.org> writes:
>>=20
>>> Hello,
>>>
>>> For some time now, maybe since around linux-6.18 or 6.19, I've had clock
>>> issues on my C8000
>
> Yes, Dave and me see similar issues lately.
> The parisc related clock code did not change, so it's mostly something
> upstream which broke it.
>> I found an old patch at
>> https://lore.kernel.org/linux-parisc/ZpoWGfQMJY19fOyR@p100/ but it
>> doesn't apply cleanly anymore. Is it still relevant and worth trying?
> Not sure.
> My main intention was to be able to run in tickless mode.
> That was one of the patches, but I think it had issues.

OK, Matt's
https://lore.kernel.org/linux-parisc/20261126-parisc-cr16-smp-v1-1-fb8e1f73=
0eca@gmail.com/T/#u
fixes this.

>
> Helge

sam

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEBBAEWCgCpFiEEJaa7iN2bdkxrVUHCc4QJ9SDfkZAFAmsLPlsbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25z
Lm9wZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXQyNUE2QkI4OEREOUI3NjRDNkI1NTQx
QzI3Mzg0MDlGNTIwREY5MTkwDxxzYW1AZ2VudG9vLm9yZwAKCRBzhAn1IN+RkJUh
AP4vj2JTcnom9h75yvYE4bvS6E1iigefv9iPemXSMme3GQEAock8wpR/+kZLuZeo
C9g4byTIXpOgwno7towH+hfNAgo=
=GVMP
-----END PGP SIGNATURE-----
--=-=-=--
