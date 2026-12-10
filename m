Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894459;
	b=qFuLpC03pkbGWJMGSadXSQd61PQfsdABCI/5U6qCIHoyzuOh2ZydIlYB9be1LAQq9WRR
	 qDyHRTZH87H2GqlsDlZj8y02FbWD9ncRn6USjMRqyteh1C1GFlxumgHqZje8+XZKjVJJE
	 sq0ClJCO+ddGfqg4dN0pA8pAuzZLxrrVjX9I39mwQVtmkopBDl6m5inQXEK7NgM7/Etxf
	 r4jtpj/6lyUZX7PqNHnXyeQMXs8YoIEqion0zsEB/uDXDkEZY0emw+ri+KSkyYbqV9XCG
	 +gK2hoDepv+9gmEc2Vms3wNpjsHEfgegchtrwrHVqbpb57BLLn18cmxXCla7FiWn53Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894459;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=J8nG70b3B2FmL5tBMc05myksLoyGNMIjS7D+xiqENUUrjKlcZ/CxeWp9hA7Dw5aGBraZ
	 M5vI+141kP4cgZf0QEaKZVrVl3EeIZWJAvcteAO/tFJ8d8tM7gZQdVa8cJs1qjM7NVIqp
	 B+NV/BgDVVigBXArpgQnJmtNN71yxMJC2XYzW0eFHnFpTUjK/NcaZMA8ddcLGxUh9fkf1
	 nD7ilV/x9uJDaPMsHJNRsXLINq3l6nHj5w70JilgUwnj9onvPB1aC8iQqSLMVw/zTI2oy
	 YYcS0RZU6zSK5Uuobp4eNUyilqEVoJlwkVvDWvjMbtMBAdWYtzRGhyM5xTHJbIQArmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=HySwMF6O;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=QgbGoaAj;
	arc=none smtp.remote-ip=23.251.234.5
Received: from e234-5.smtp-out.ap-northeast-1.amazonses.com (e234-5.smtp-out.ap-northeast-1.amazonses.com [23.251.234.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD717606A31A
	for <linux-parisc@vger.kernel.org>; Thu, 10 Dec 2026 09:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD717606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=HySwMF6O;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=QgbGoaAj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894457;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=HySwMF6OeRb+Dz7LO4Y7jwE5V0iumFRbf72dtBLuvK404+CLdPZ5hd4azMrCktzu
	yMo7OrsAFrdtwXFufhfhlnl0dIeaXJ5ML2PDW7e+VIYlKtNe9H1F7rqwBwob58WQQt9
	sbr8XRoaSm+kzYmgDQXzOQHf2eXKatYQ4pt55EP6pN3+XEl0pmfx3ZJxMpE5izDDDBW
	jqXFpRajDknXYclWkYRkuZkuImVqvOQX4Klz1QXXw+dAz9hFcAFK+59q2EDcfCaJ2cf
	WvP6as1t6WKCppP8uJAS8p7SbwL4Q0640g13o522b/cB9edsG19HR5uABOspJoF0KnU
	yYzJ4GrxZA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894457;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=QgbGoaAjjgnFi4k7AgyiYc+oO6vlQpsNr9ddYAzOhGmyFnXVZ702S7sNRZiNeorl
	XicJRAgPN2xHvnXUjNoZvhuYZPKzK8wdLVC9WYmI+6fNf7vUPwjqwV5i3fmHX9JrHPE
	Mx8N0nMW8nBp2kk1m/snLl2nzhvEv80UghrGOp74=
From: Customer Care <care@chinamailservice.com>
To: linux-parisc@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8D?=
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
Message-ID: <010601a25f417f17-594fb6f5-f5f7-47bf-9e91-12df7a3a8a1b-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:20:57 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.5

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8C
