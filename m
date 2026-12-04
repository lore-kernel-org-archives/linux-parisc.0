Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411688;
	b=DdzMMdHP/20Ry73Z47xJEHlDeBK7ZvTmz1QbaiG98r3DG5n4lRRmKWcdab/fHboq9ZF3
	 ntJ+zffmG5Zc2FETJOxROmlWlAfGmBDahz3E6ixNUDfeIiebo/zLi4OkFg9X6w/bCppbs
	 GU2s5MGfhQtDVb+AhBLhFZHHZhPKhR6GrVuTN2bn438RoiXmjI9mtMK351C8ayKqK9Td+
	 WwBFKQUIjv8PWS2shiFLVtHly9B5HNAPRyXQ3BGQORjEjUKh/PmYgq8juEKWSvzcp07vn
	 xwwt229s9dw4gXHbqXK8oYaMkf+GTYYAxGxutTqOMki8bxRRO9VctISQabWQyFMD5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411688;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=n1cs6qr193wx1xy/8e7ZyXdSVHjFeXQfUxd6lxIVm0k=;
	b=Q4zxUlNbVidJpK1IosePdrGj5MCBqKiXHn+/I2yKwzY3MSiaVUCp7YWyZyqxmd6w4RrI
	 zGr92JyFPmwnl6m2oCHQ0SbgbC9ItiIucCRNXiY1lQUpuO7YTt+sfZtDMK9txsxTUYAv3
	 TBGLhWA1dsRdCKsrP51ax3hx6XdHXTDIxpAmmGfyhW/9uj+pR0WCxATEcEX1BP93Vndf9
	 JIk0iSHOiVsKEOt98TTygp2JprjTRq8HJBeS2cklKlHaedlPFN8tipPB2IpqFMi6xzYlR
	 66JfqVrfUfk4HUDDU1qahTcIMzMVCCXMsQ8BktLrpH9WoF/M060MdBzFpqzKTAu5BUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=As1NTzWx;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD41606A32C
	for <linux-parisc@vger.kernel.org>; Fri,  4 Dec 2026 19:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD41606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=As1NTzWx
DKIM2-Signature:  i=1; m=1; t=1796411685;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LXBhcmlzY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:loU00TLykVzxFBjnN9eOC2OPozS5
   O0pjJ7ljy5MhzJkndFUZiwP4HkRYRGjgecb/p+k4Npr/Em23N9MBSSUcs1gm16X+qnEuxGDLqxP
   dCtMjeF3PELswW+0Gd5Ql71HHNGPgxj1IHP6iAsJNdouPvwIlz1VITDmuCLDp0FoRBuiQKUwu74
   Ua9/NfMRG04P1LtwX462XCkyZRoWK60U+PpWAmeXY3jsEeG5wYDXDV7brmUls74/PvNO9OR2SEG
   l1zz960/x++poLL5/W9g0VmmYtJBpFHHyNGV+KfXeFuDFZT2J7/3GHMRJNWfyUZFwBxJmWrnv0a
   D1Bq8ZSSQn5NWQ==;
Message-Instance:  m=1;
 h=sha256:
   jG+422Ex2b8LzSpA42a7S2tM8nrKFbLJMO0RRZwAmwM=:
   dkWdsYzMwoydRtFEPfudZKWHuAsVYVimtug5bp83yaY=,
  sha512:
   7jRmAuPpw4LJPSonSr8Y5blC/QxRKwsHKdgHFtT1uEl4oGoCninE8z8OU/CEurKdxIkr9lV1BA2McKXDS0dxlA==:
   xbQjn5KV9sbpGCsPV3CbhSX1flxbSQ2XUtxYObDUzhJL1Bi1Oq6XD+lW+wjssKn4eom2KcR4xA9Ws67uKXjz0A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796411679; x=1797016479; i=deller@gmx.de;
	bh=n1cs6qr193wx1xy/8e7ZyXdSVHjFeXQfUxd6lxIVm0k=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=As1NTzWxcD7lLHmVM9VfHhIbFHfEUPRaiMrrRWdOnfTXetQ5saLuFJGbMu20PS2f
	 RBYriB1E5+/D3IEqRlHRxPs0Ffs8/M74gJoV3SaspxeRuLDcW+e+8J8hk+8Ai9uG5
	 Sy9jw3W7pqUWu9bJSzjRrQReRUBJ8rSl3Ie8eBvShRvf+kZ+zoyvIp/v1Q3F2C36X
	 CEwGjxXs4YMSEMIFFENDM0FDCiVLwL00n4Bsdy6TcRPr7TDb736ewn6/vkqZWsaAy
	 U0ToMd7LMY3dC8YhyzvU77CXfymEk0xOd0iMi07NnSD7IA/JDJF7kdtJHa2ZCOF+C
	 2ydfJ2GiVc6dYn8fHg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mr9Fs-1yDruD0dTK-00glLV; Fri, 04
 Dec 2026 20:14:39 +0100
Message-ID: <5b4ed72a-f8ce-4100-b1b2-6f65dacef432@gmx.de>
Date: Fri, 4 Dec 2026 20:14:35 +0100
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] parisc: fix race in iosapic_unmask_irq() missing spinlock
To: zhangjiao2 <zhangjiao2@cmss.chinamobile.com>
Cc: James.Bottomley@HansenPartnership.com, linux-parisc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261204095722.1909-1-zhangjiao2@cmss.chinamobile.com>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261204095722.1909-1-zhangjiao2@cmss.chinamobile.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:LeiZnknwU72VzTnXbkZlkCWNjO6XzSDeYdR7kzRiKcZr62ThAUI
 l5zK0A22ZGht8Iws3oN4RTwdOHpCR3mD6igyfSi5MMEn2+eRvvoKVa6KRaAgf3hS6DKv+B7
 riYTzqZXpE6ceoFR1EDrxHnk+WBzu9cws3JzVFORFEVGfvn2ajXLCxHXYUlTEmGdMZS+rX4
 AWwNZeGPE7F4HPj2mb5Ow==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:a5lGcOWDm/o=;VCr4GLFhQA2ywDsJjHv6viMy0wJ
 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

On 12/4/26 10:57, zhangjiao2 wrote:
> From: zhang jiao <zhangjiao2@cmss.chinamobile.com>
>=20
> iosapic_unmask_irq() performs an IRDT entry write via
> iosapic_set_irt_data() + iosapic_wr_irt_entry() without holding
> iosapic_lock, while both iosapic_mask_irq() and
> iosapic_set_affinity_irq() correctly hold the lock during similar
> read-modify-write operations on the same hardware register.
>=20
> This creates a race condition where iosapic_unmask_irq() can interleave
> its two 32-bit writes to the IRDT entry with writes from a concurrent
> set_affinity call, producing a corrupted hardware entry.
>=20
> Add the missing spin_lock_irqsave/spin_unlock_irqrestore pair around
> the IRDT write, matching the pattern used by the mask and set_affinity
> callbacks.
>=20
> Signed-off-by: zhang jiao <zhangjiao2@cmss.chinamobile.com>
> ---
>   drivers/parisc/iosapic.c | 3 +++
>   1 file changed, 3 insertions(+)
Thanks for the patches, zhang jiao!
I've applied all 4 patches.

Thanks!
Helge
