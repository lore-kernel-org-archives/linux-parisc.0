Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636821;
	b=5KE/FfTlld1He0AZylipoTyDXmQqCoGZM0fZUgNuyB4SrMfU/8ozw+1G7WX2KRnAAZal
	 qbWHmsY0ETMe/FGGWKlY9vv2frXxpZXwgDYDgx7e8VJ7o5rP9EhM1krL/l+DQh26G9k7W
	 qavOnSABcZS5qR5tOOSIO19w8MEQeGMqf07ba4Rrd6A2vgj6LLfGylaI5I57dIcw+WAZX
	 RgPL2xtUTtKoiNkCnwS/7t/u6sYUsSL+ZwBe6urD1t8wjX3AJEqfg4ZHyosCU60XS8R7O
	 +UbqVdoSw8P1Aa0vLWsqFpgxDOaAQHgb105WZqAnW3qD1PL4/imtdztVO/evvlKNRow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636821;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ly+v8SaT4Wz5EsiUirC+EEvPgfkbFBUJBIoxi0Niv6I=;
	b=XS3qOBcfW5NiVfff0f8XWaPhWh7cr1cF2Su255yMYA1FU9aWoFV/1PMRpc5emv7qOY9c
	 vnoV9w74wzPKgqdcEWO4rIKqHJ5+odcLWpW0TDPcGWeNdZIUdqg/1NqQ79PBopumESCPZ
	 XdbADYoTPQLhE3b1dqNP1g+fJg9z5Ykum9GjsXC8Zt1VrH5ZKz/k7MVz6B/FViVLByoAg
	 oJgNNbeok9zzuFYtCfv/iM/iicvSkhdOCImsfw8A2MYgOlQik0w3EovTZsjaRnvJF7JTw
	 JHZIa2QW7gnfXQ2f7aOYBo4VX8OGZQvDqsOuFFz0rB6+mFkgvatvBnfZudeaQWl53FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=CzjQNN77;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBB3606A337
	for <linux-parisc@vger.kernel.org>; Fri, 18 Dec 2026 23:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEBB3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=CzjQNN77
DKIM2-Signature:  i=1; m=1; t=1797636818;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LXBhcmlzY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:AvemxLjKFJsxICVq5Fbse4fvd9LJ
   h5zS8MbJ9waSkPE3PCZZodwZbPimxonMsvOHTqMMBQWJt0Pbj8JlLOWGl/RSVerZCblHZ33B8zC
   1SBsscbMlDfJsEdUbg50pT4Y3AcApxtL4d2/7KYsvHv6NHDKzklTplIrljLIPtGJ3up4/wjJMe1
   CU2Ycvr9ItedaLzxuj3djUBiY6MM1O7heB5StVhci+M45YPKZEALkbpln/3kgxWOXpNzvRjBAYw
   VzOkoSrTg60ZlZbuUo4rw7in/NEdyT0+tDPcgXM7RjH2UxXQkKFBAYAwT2hLosRUBFlq7Ue89nZ
   x+qvhvz08eGaNA==;
Message-Instance:  m=1;
 h=sha256:
   a+H/u95Mb0ho6/zz457Avfx2Cn1WRKdhcQS63TP8rv4=:
   WxGXiltMPgF7ELQMCjTnyFNwr0GS1bcFHqQSt9Gy9d0=,
  sha512:
   wmbAuAzhNmuAxViAC7IFDkh8t7aul6MS3dDlrYabfF7Vbs/KF2hRfqdxjL2phvYdSpKTZKfGvAbW5bA+9X1wZQ==:
   YjpIIV5VJ6InJS4eB3xCK3z3YpFmSR6LYmVT9J9DJrIAIuOFjK0yp3EjAfvstSMmF7apoMUBlReYNnM/cM2U4Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797636808; x=1798241608; i=deller@gmx.de;
	bh=ly+v8SaT4Wz5EsiUirC+EEvPgfkbFBUJBIoxi0Niv6I=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=CzjQNN77Ek/AtaZcopUhlDOYDH5TWNR5u0H+ii6kFQ2ym2logmU+WvMGvRt7+UTW
	 pgV8TsJIWfvVBd5lzJ3wYr5s18tbgOEmTlr1oKrFwqRRshzX7Yv/z3ZsEpaY4u4ZK
	 pBduZO2yZxMI71yg81BuxgR909N1LMbNQxLJDGDoJoLNtuFfvvennDjX14t5icPfW
	 Vphzsnfcp6Jkp3enHHjB/7ZRHirJNOaeo4cNM9lmRLlt5nbLs9EzwNGDIY7y8oG07
	 JUAH5h0cwsON6GTQUipMUPrYaraDoqLA2E1fOMBXjsqR4VKIVpUS95NQFKNifbELv
	 OsrHl7UAw9pjWPt17Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MDywu-1xUq680DvY-00B9qP; Sat, 19
 Dec 2026 00:33:28 +0100
Message-ID: <1c275b4d-7a58-4053-939a-e0855c3d46cd@gmx.de>
Date: Sat, 19 Dec 2026 00:33:22 +0100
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
Subject: Re: [PATCH v2 09/16] parisc: membarrier: Add full memory barrier in
 switch_mm()
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 John David Anglin <dave.anglin@bell.net>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, linux-parisc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com>
 <20261127185822.158216-10-mathieu.desnoyers@efficios.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261127185822.158216-10-mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ihXdcwRvJbknQuQJGVLjQXr7Ice8UyzjHjoLA+Sbh9ASC5U6Vo5
 xqt6uWU8YaPoscVQtNLthkckCJ8WkVa/wCWGitaCYgLygLok6+z4qpyYkaJEgqKr+eSRqDx
 +qIPIzwqanhcJZS1pz51yJZwSNSyXY4IK+XN5XSIW99RT8KCXswXyd7hdnANJJUwiKludUu
 zQ5K2VTGP5/tmk1pGEILw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:K2pJJMiDSX8=;wlfwRmDAnJu/Et3oEb7pwEHlou1
 Z97sJPeN1zR/hTwnDj+MQ60mX4ViM/WhIIVM915ilfTLeGUKfbNVk12R+Nkd2bMdIV/C0OLhg
 Oy3ySNis0/+vqDjiKUeWN5KzrwrzCVfUxxvDksgp2mushS2C7//hzCvzFlTwHEMhCnYev8Bb8
 5JoAhKywHEBoWFtzdmA+FRpo+inYjav1m3NzUuWbObUaBKH7/ZsPytnyAicAr2n//6tKokdK+
 E9h3BR7fOMldu0GzWYhU62n3+zXWBMzOJCj9LhEoSjBgr9B/XSJZloi4BSGPwAEe21UitZyc/
 XY/9YLJMN+UEP/LWRZ3dDJxYHmwlovBDiZKShpR3oMCnkEe4LcMsQ8/K0FIDvSnoRY8jmoply
 NRaHXNYbL5+/NnbhPN7qqGtM1j2yFoESvmJqr/Q0RnR0cgpZRKdowFOnZOEVPMnth9lotIfdL
 CjHxl/jVCOwzJqkXcn3z4bxa0UEzqholc2aOXrxNDC6YwkcJlgILf/0flBVaUSM8Ht69brVUT
 u87KI88+tH+4F8bhx8BWKgtDFiljpZ3jiyQ0/MbdZJIwCEkvpyX8XLECofSrWvvl1ucwN0UKi
 9y1b0mgXARfxZOexqB8pyZnuxZenJAUVh+3fGYQb8ZExeo7OfgHL+B+HCCxOWNm5tQ7MWRdfg
 ZyXZ0EK09rCcIBnVcztgwfA0GElNAnfqVBDXG9kHDIuc1rE7HJDc8ENbqA7oFgUjwXFKzIeZ1
 54bwCFiwvbUG79R/x54smE2NKCZjsawI+zEoiQxwAYxDemoq/uvNrXJDrmPqFMvvMf/90E58P
 WQqf/LL2WjkGke24FhyPink933zY3gV2Z680uZKDA3RLyCLYhACA75DXbUETfCPX/x7BcS1Br
 79QyvgDaiEH5iIFo/uq6d0e2DEycmTREmD62Be6eVSsQ9ufjCpEsXqxrz6nQtYbsW5aFkIisR
 zf7Wh9r+2p4GUXCtDtC44HCCcfInzjSLnnTqJUlJjFiADsJHRI9Dlf1kr88zUs7F4QILIrtQf
 gE6SMfCa4CyClz8vdunPAf8HGsLIkXYxcetE42OIvVn3G+X5Ysiq7E7L3C3ZBSXPkgTqilCCg
 dvFyqEAVJr3J2NJWBGDAbM5tiAU2zEOtCIxizuojI5p+VOiALvz9MeuC1Fjo88lTqI6T4aKN1
 CCAYY7eOoXsChzQpSF2Rkp7ToqEFY4Br27QX1JQej6Alj2wLsRXSZTtx7Xdhx1cr6xLqnL6RI
 oPTIl/Ljyl0m6sxXfUaQo5FzDuxp0R19bQ7hp1F7iOAuY/O7oTW7qRhuKudIYeJYIQUFPk9yW
 4as67j5gl8gv3GCf5/+P8dAs+ZZIegyFbQ4boDGk/tj27Vc+Cf66s7qYRF0p3lzGATyIIH1ay
 5e+pIM1CjRLTVFKff9uFGBHr/f3tSVnOwykLPngpuhUJcdEYAWk6HvMebYxCatLLohYdBBUGM
 JMWYc2zw3hmmE+XZP9nMTrkdBPVkQrC79U7czvvGqro1diBwdjCCDIYaWTLM2Q5uQ/tISNMak
 QrtJStFho+jOuoXbRpWvzpVVL7n7Egh8wdVj7VZ40YFu/sMMbLF8Uwfj3beOq+8e1Jr76rbVJ
 8OsvbH1gCk24igufgTaa29Bu+g8QLbsmb5c7uT/UE7P8Mv5/U397m9v8pC5egqSodfwF9LrF4
 APzb8WjWTfd/udbOLV8SJDkYZa/bmS2oFX4U7MuxfVKl2EHUV5lwB+EgTN/xYJnLE/VH8vvTX
 QDnA2dPJrZ7TTEPCupwnkTrRL8GLryAgG3bk6Ea2dUaiXIt8nTaIq0Ge4sUVe/yr1cYo1B4a5
 Ps7bWzHuqATqYcrVoiojQCLIVOt91ma+Eml4bT8jsIzKC6o51KqW7e4ypBdXj8B6sJtGOpR9e
 2sj1YbJldq+vaEbHqRY6BVJca5aIEtkRu9TXQVrFnPj6OXNV63TYHybJ6/4Z6K1kKCj93jhDb
 /AIdmN0dvgew/DfzcQ/DZ1FOOjr7smH3mIzaGQCQfo0gJF/qgsvu/fPBK9pak0MHC0PlcfuMj
 ByO2HON+DXQBeI75p2j777LCZ4BuQww1RSXVbtepufh640QXoyyGWibvOaqpPhBAiqn8/CBYM
 0mRaHuu5+V4cFryOuHPlsKFBpa3Ye48V/+cwpCAeEDFaZ1hETqcQtZUPxX4W9Tx3WQ5H9s9VA
 DlbIwzMsFP3mQNLnFQZIik/pIPhvwK6IBWUa5mO1N6AqeZU2768NjF7ULz5UytIDrYYah7CP0
 nDvnlkVO0MO6B3CeQoot4XV0oA8/pxjM1ffIAy9xHt212UnP/ygctkFVUyOoeOOXJK4eYOyGo
 cCqjem8ISfXAanyL/AUOnDDDVUWiACO5okTZU6Oxg52qHXZNb+adDxKsiSauYsky0Hj+7WZdH
 qzVFXOq/QeTMeuPnMFg27+XW0W85WnNylRRrLzr418ytCwwRuIWWJ1GIA80h1GVn6IDZ1jWJ/
 KDhfyn7gt2x42DgxnZp9vaXsOqYdmE7sahAsysu/qWpzT2h7LWhwfdW53ICfRSa4fhnwFvKOd
 +KrPN6k6A/vxJY2l1fQfzSrNTfLpvsTJdLYgyu7wr3AqTZ7F0GzPm/Kl4e7evd7/0mLpfGM76
 zPiBoJY2f+WzjunK1iq4otpSgYYLvvn0vvDl6eXCiZQNA/3iOoe7BGSyhPV8ZO+1uCvY90SGt
 eF5lHuQjxhtMwFTK2SU6fhKIrCpt4Vjq4KkL+7P3QP2rL2nAXOVdUQALyJtykyu1lJV50mnNT
 lZ6T6/fNzCh5H0auXVAmTn7E7zYdLNZeq44HqdBqjb7UVjKg2xz/pffsFkrqZp2EZCxXqUIum
 3jcYOxmQtl3W0oQvtUM48HD/+p0ew4oEU+jQrkdva9fjEEL+CJdaHuM2IqZDGer1/Ms+8+jD1
 j9T1yTHlItcr9hyDKGPZ6nbHz/6dFuA1OcXOUupf/ggKWjFljIjxRVuGQv00++7oieHEEBYi7
 bGf+0ZFMlOxxJsWuUD0LdCkePTecKr6eA/xxT9PmxeXUjrerszU/qfyyaxTU7qOTCeY59tv1r
 QwnXepYCR16Z0K9XufCm6m1ZLbmO5oQyntW+SN4VqrjHY1Wrjc49NTp27YKRSvbTvn5KLOK37
 vVGTHQ+ZrP/BzJdYrjCrFKcdQPqFj2kbe7bcs51JSUNogDAzL9pP8TzbG1qNVQYWdl/GFw9Nd
 1+pDYouv1odUKJM1yodBP0Foe/ewrAxTJ3xGcbWX2QmD62t1lBD9p46+KxPiELUlUYxPMRP2U
 KYCjFT9maB2HYXPYjzX4ruW1QTkc+4bZTaZGHKCEcPPl/gg6DjtT4mzt8qbnkMSvZoqU43Pm9
 uH1KoxQboFMmI7QnFjjn3vl88eAW2NVX6HMVTUVEhO8vVnAG71JeZcyHGeoLKbc08MURapLCb
 WHSg0cCCTH3uP5wjLr9NxdTQub+N8FTsiZqYUCRIOhg/dbL5k939et5tQBe5/Sd3znB6rC+lj
 NwZBEqZYbKGlQ0BJf/VFoUiotmDs62KcnVNqpWTrS5XtqLcOtaCZQLfayvEAcHv/eDQ3h8BIY
 TOxrPDrpyJQ6YZmpQh3MB0FwYIBq3QeppdqvqqKSC0wDFOGj8pwwd6pUF7Gx2ysmCSQOn7Pbz
 Z2c34iZGS0Z7S5cJV0ug2HQAytBFfSEOOEliN92C/+bqQVHvZGFNDT0nbPtjE9JDbFvqETwT6
 3C42VoRTd+LmMwEsScOSVB8IqqBROVh3Q4oIdTtJ7FMiW/wDepWxPpiI6ulLJGGrH5+B/+b17
 1iPusSFQrOkS44Z+y6a7XCajBcWbpezEmiVMMveNgSf6Rtcv7yI2S9P5WxEl9QjyGxc6NLgRI
 /QRfvrtVVcs09wGf3K+ptHQvz4ShQjGJ8DDejR4eSmGNwtoQwYMj2cncZpEJR78DLTa0kPb8s
 prhLK/KhJ3P1iTUpAdT2YN9cV5OHWTjY/JYao8Kd8Kbis1H1mS320TitF5rF5/vo7bE9J9Y4C
 ozTxpfYBTNywX3cGuhVhqf61F4+lZ6dOQtv9b3zfQe+y/cbrkAyic2fYLhnzOhgxNXkXnDL2y
 NyG4AlOKQfKzofx7iqJlEfBolTx3OGYAQlgQhtMwqx46JbsxCXq0nJR7NTwyiAgCrVBfyNqAf
 SWqou4uE7jlTYB+BB34ZkF1BVDW5Z2ocAr4epMBStFDAigEge0QFUWrupbcL0XCnsvIDU37rr
 qfKGTuTIzJ+DYzMj0SmnPOerBP52NV0+eRVI2lfhGolyTyc2g3cMu/iogZk/JrPzF8nNuvyFt
 T3pg4UmGFsYOgBW3szuIFaWHlHAQKDJcNU/GAE6Me0DBpntOT2/MjRypeSNFsSsHC8pu6+Pq2
 TSaKAlbhaZrz9Bp8DVt5jdEUE+lmCfoAscMDYgX8iSOqOXjANcvXySBkXxPn7WAe2ByRfbmFc
 cYy2P24lexc7Pu9Yotla5KtiI71qmACdIfzL7A/B0o+3BgrSeJVROlEVoo9hr9t4DECDzlNvF
 nLBBbQ2QIB+jXpEbeutKHDZknkW0b9WeaCrbENW50EEtceKF4OfIMkzz7nYxWfbk5IgBQPHch
 YHQ9+na9soBImLnR6moltyZLcIafDNiyk2Olqy4f3Y5d/cf7RxNCSFerIl589bi+OFRj/XFs3
 nY2Q+xkW3h3tMhzxVRJ41pT/zTdGngNthMq5zwrNUPdFeaATg7wvsahjv5gYfwOoKsB/0jE2z
 TZtxj4L4yAim5wkucBQIIO39JfVjttsr0HqruZWdyP1YCGhf/38dFAEBgaGpmStqqq+zmC+nR
 j42gkBDhaaVQCyrlM35LpMAszHi+ZliPxI+3ATa9Zb+c0Y6jWuI6A6ATL3FyHiLJDc15hbvUE
 4T8FxQlJPLYv/v3ewSz6tfolnI3UW3rHnsZArcWnIHkE9jfY/mVEYtWLRUh7i/wdSgFpVPTzP
 lrxaZIN/VB8dq32TptmXtNc0rD1f8bpDPY6R23WHjZTYKXY6nXJL6N+SzB7fHVNKxZGQJ+Laq
 Uti36dMs89KDg1jqFQJyCGB95CYer3iX2LcF48Wn9sFLQyQHH1dZEg9VtvwLRv8+96e8FoB2f
 VhwtpRSE8RyTHA5KZHqt/ia2v8qKYe/ercvw5czBKTHH0AxkcCGXLMGzNnlu+rflZZ+9/sGa+
 FzjhDnvIbVmgn1lO2FeNTfCdxLKY5m/LAnevYQJzVGQPDy/uH0eVap9YQBW3W0s3P5ejpUlNF
 1lrGxjUFmh1CXfqRVs0GbeNrQBD5+Trygxj5L42Kk0WNMJOSR9H7wiXXbvAXiLx3FklQryVXf
 WGmYXtoNdpauqEizuocX3j3TrbdcjpLKitdoldvTLrGPw24PKZtYFbZlA+J4sEbbOYtC1ilid
 dCe2YuN4UU5p3P7bt0CbUQcTy8EEsG0m3dKM0V3DX2s5gOaxfeHtuoKuPfS1dHPW0DvS8Ew4b
 LxuNL5D7B0I6Y8sp409aBZCfVgRwrC061NUl232SX6rXMXQw0fQxjHGj2uLC60IQ5PRXdftTG
 qEYlK7BOPTyQss/i1ikavBOtnWZPuji6LrKeuicSsxhzNYNSf48/TwLFmOm0fr3MfjOudkxGy
 UFTjJhSeT+kgnoeK3TrnJnbYes9wPhQUl6G34u26yjWPo96Rps1dJrNsCQFGwM4D4imNbxdHH
 41L8Jcuo2zkVwU+wNOrxhQYhJiloD1woMwZpCizUTCrPhcq7+GD1p3uDFYod6snPiEOkf2mBW
 Mc6g9STVx0o6eqjdpHZ9Ck4mtInsvdGkchIKB/Lf0nzOXU6h4kJDS/Sk50UQDURcTXD/rMmGr
 MXaaQ0VJmw9XzwV7ttEKoc1lSVDlXChs6bugjTQUEO1Kc0wOlXnjg7QrTSLmfD2/W3CBIbcw1
 VQndcmPmYGLi3NTi6ZP3I0GC31H0amIx/7/ai+5R0FGzBLVTp5CdEAsnembv6Rz/TxpfILAiA
 XqxONpYtx0DyEdqdegprluvsi1ju+1EI9z+OlaQY7qqyKJd3+OnjTa++xPkXv5KeEmSSUpMle
 qXeGXagnj8NbI7kAHAdIATI8wuSg4lpjv0VreFyZWCe9OGO+2PAsozcdSqO26TiVGJOQ/nLy7
 mkecmwlPDOJWjr78X9hZBXOIFAtXFFVKd1sWXEY0HEG4qt8r9WqgC/EgiIEvA391X6AjSJwn0
 d5SwhW1Aktk2A/9v+kCA0skbunezs3uykQzeCbvcVEc99yormnH68ePI6V+AIn2XlYA7Q6bU6
 v2YaJougquAAZCNbqIa2lirUYEptRG2KINxFVqzu68TH1vO96AwRkMnJ9enI5lhGGHOVJzlU4
 3BdLp222ekpGZ6v97TksX4KtKliWUaLXuprGuDfi122ZYyXXLKVNrc1wRuSpgDWM8E5EjysE9
 kl/6tlQW3no6szk9HkTw0r4MqZXfYfmVVeveUeSl1OCekMEwehIGR6meY3I90XBXwzs3WHJzP
 eyyovrWvYH5KMAxKeXTXBfdMShs6BQwqlDJarOQl8fgyek3WGaxk9q4qfez4izRKVErC2Y+DC
 3rRnRkqEsKjE8Czrx1bMNTY+wkZSRJ/am6ZLXTwUT4Bt2HEVFCvGW1wJUPs15vmDanqaiTKvP
 Csg99zjd4lvIrs64TIHPpDJa7g9llDAdCUy8jpQUrLi76INf8fud3FNcFwFxBR2dQ0pgJnO4x
 aoco6l0Hxs7d98HnTNoMdkKvnB9hciVovaCUhqyYkKdz2ZOZ1o6aLYBJRLNPjxq7bsuiMHTsO
 WHJK8hMUfIZzRuQloLa5ZjK4KehfXfArev8CvKvi0yDDQzRAow6bXvYmVQSHERCSqPnd3Bxas
 tN8bbKsEUclp1E5EzC7RMU59bRpOseEgj2EfcLKTFc3iG8HjSXQ4YEbPHQ0EvEJok3JoZhR7w
 JRv67bmoBaVha2KTspUb0OJI7AEBU1NT2msY689+XJUer2F2qnYkcRCeUWxRUhTw9WkgwW8ES
 NAMys/SCMXUStFbzExoulkmZZ1oRDfmNxN5AQ6zNvt/tUm+wg1CCpSIUdLKHyVjtVeZ22/hXd
 Oq/v0r0n+IBL4krgPxuGxs3VEyAVTbOtT90TCTyEUkQAATrqCMVddOQi6oIVksBn81Karb6D3
 E5Kyx3/3U6roSlTZHotWQhes08PBe+r7O7Fz6oOmX5xqH0rSvJNPWHK/WeYrNlu4/pWS+5VU1
 7hcR5Ui/B4+/ZRtgHGErXGdfZrODcDHDqt2jzGKO/aJeHvKSV6IcPXT1Qr3v42xx2Ia4yuaqs
 OpaoVwcZSsHgY48jhvZ+cum6tHb0xgxNKr9dT4qXJPj51axgwfaW15urtSVmu0DJSxC6MZWUa
 XaKdQL1wAukSnBwn0VejHL2FQM0ZVRd19k9SS5ISEBrXSYHlULhLhehAWqLu5rran+LvzX5EA
 CBsQc/dUMaPSQ3iz4iDgUzy7+VL4XQvZUTELflqwu+7VsE7mJp0YBemkUN7pUPFyY03fmUI0v
 aX9F44JGcztR+bfU5iOW/0SWqBMA==

On 11/27/26 19:58, Mathieu Desnoyers wrote:
> The expedited membarrier commands need a full memory barrier after
> the scheduler stores to rq->curr, before the CPU returns to
> user-space. membarrier() skips the IPI to a CPU which it sees running
> another mm. This barrier orders the user-space accesses of the
> incoming thread after that check. See scenario (A) in
> kernel/sched/membarrier.c.
>=20
> parisc has no dedicated barrier. It used to get it from
> smp_store_release() in finish_task() and from spin_unlock() in
> finish_lock_switch(). The first one issued a SYNC instruction. The
> second one issued an LDCW instruction, which is strongly ordered.
>=20
> Both are ordered stores since v5.9:
>=20
>   - commit 157e9afcc4fa ("Revert "parisc: Revert "Release spinlocks
>     using ordered store"""),
>   - commit e96ebd589deb ("parisc: Implement __smp_store_release and
>     __smp_load_acquire barriers").
>=20
> Linux runs with the PSW O bit clear. The PA-RISC 2.0 architecture
> then allows plain loads and stores to be weakly ordered. It orders an
> ordered store before a following ordered load, not before a following
> plain load. So an ordered store is not a full barrier.
>=20
> Nothing else is a full barrier on a switch between two user
> processes. switch_mm_irqs_off() only writes control and space
> registers.
>=20
> The PA-RISC 2.0 manual lists the strongly ordered accesses: I/O
> space, pages with the TLB U-bit set, LDCW, LDCD, the TLB purges and
> SYNC. MTCTL, MTSP and RFI are not among them.
>=20
> This was found by reading the code and the architecture manual. On a
> PA-RISC 2.0 SMP machine, a thread which is scheduled in would run
> user-space code without the promised barrier. User-space would see a
> memory ordering failure: the caller of an expedited membarrier command
> would miss a recent store of that thread. PA-RISC 1.1 is strongly
> ordered and not affected.
>=20
> Do as powerpc and riscv: add membarrier_arch_switch_mm() and call it
> from switch_mm_irqs_off() when the mm changes. It issues smp_mb()
> only when the next mm registered for an expedited command.
>=20
> Compile-tested only.
>=20
> Fixes: 157e9afcc4fa ("Revert "parisc: Revert "Release spinlocks using or=
dered store""")
> Fixes: e96ebd589deb ("parisc: Implement __smp_store_release and __smp_lo=
ad_acquire barriers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> ---
>   arch/parisc/Kconfig                   |  1 +
>   arch/parisc/include/asm/membarrier.h  | 33 +++++++++++++++++++++++++++
>   arch/parisc/include/asm/mmu_context.h |  2 ++
>   3 files changed, 36 insertions(+)
>   create mode 100644 arch/parisc/include/asm/membarrier.h
>=20
> diff --git a/arch/parisc/Kconfig b/arch/parisc/Kconfig
> index 77f67028ad89..3d6b4cc8d6a5 100644
> --- a/arch/parisc/Kconfig
> +++ b/arch/parisc/Kconfig
> @@ -13,6 +13,7 @@ config PARISC
>   	select ARCH_HAS_DMA_ALLOC if PA11
>   	select ARCH_HAS_DMA_OPS
>   	select ARCH_HAS_ELF_RANDOMIZE
> +	select ARCH_HAS_MEMBARRIER_CALLBACKS
>   	select ARCH_HAS_STRICT_KERNEL_RWX
>   	select ARCH_HAS_STRICT_MODULE_RWX
>   	select ARCH_HAS_UBSAN
> diff --git a/arch/parisc/include/asm/membarrier.h b/arch/parisc/include/=
asm/membarrier.h
> new file mode 100644
> index 000000000000..822dcadaf9bb
> --- /dev/null
> +++ b/arch/parisc/include/asm/membarrier.h
> @@ -0,0 +1,33 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#ifndef _ASM_PARISC_MEMBARRIER_H
> +#define _ASM_PARISC_MEMBARRIER_H
> +
> +static inline void membarrier_arch_switch_mm(struct mm_struct *prev,
> +					     struct mm_struct *next,
> +					     struct task_struct *tsk)
> +{
> +	/*
> +	 * Only need the full barrier when switching between processes.
> +	 * Barrier when switching from kernel to userspace is not
> +	 * required here, given that it is implied by mmdrop(). Barrier
> +	 * when switching from userspace to kernel is not needed after
> +	 * store to rq->curr.
> +	 */
> +	if (IS_ENABLED(CONFIG_SMP) &&
> +	    likely(!(atomic_read(&next->membarrier_state) &

atomic_read() on parisc uses a spinlock, implemented with ldcw (which sync=
s caches)
and stopping interrupts.
smp_mb() is just using one asm statement: "sync", to sync caches.

Thus, I would *assume* the atomic_read() is more heavy-weight than smp_mb(=
)
and that dropping atomic_read() and just staying with smp_mb()
would be better.

I might be wrong though....

Helge


> +		     (MEMBARRIER_STATE_PRIVATE_EXPEDITED |
> +		      MEMBARRIER_STATE_GLOBAL_EXPEDITED))))
> +		return;
> +
> +	/*
> +	 * The membarrier system call requires a full memory barrier
> +	 * after storing to rq->curr, before going back to user-space.
> +	 *
> +	 * Nothing else provides it on this path. spin_unlock() and
> +	 * smp_store_release() are ordered stores. PA-RISC 2.0 does not
> +	 * order an ordered store with a following weakly ordered load.
> +	 */
> +	smp_mb();
> +}
> +
> +#endif /* _ASM_PARISC_MEMBARRIER_H */
> diff --git a/arch/parisc/include/asm/mmu_context.h b/arch/parisc/include=
/asm/mmu_context.h
> index c9187fe836a3..42ff1b9444f1 100644
> --- a/arch/parisc/include/asm/mmu_context.h
> +++ b/arch/parisc/include/asm/mmu_context.h
> @@ -4,6 +4,7 @@
>  =20
>   #include <linux/mm.h>
>   #include <linux/sched.h>
> +#include <linux/sched/mm.h>
>   #include <linux/atomic.h>
>   #include <linux/spinlock.h>
>   #include <asm-generic/mm_hooks.h>
> @@ -51,6 +52,7 @@ static inline void switch_mm_irqs_off(struct mm_struct=
 *prev,
>   		struct mm_struct *next, struct task_struct *tsk)
>   {
>   	if (prev !=3D next) {
> +		membarrier_arch_switch_mm(prev, next, tsk);
>   #ifdef CONFIG_TLB_PTLOCK
>   		/* put physical address of page_table_lock in cr28 (tr4)
>   		   for TLB faults */

