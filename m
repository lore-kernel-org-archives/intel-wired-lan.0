Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED03B606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 22:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tvZK45lr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzIBr0UZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C957E60AD6;
	Tue,  8 Dec 2026 22:48:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ttY5KxjNnHjc; Tue,  8 Dec 2026 22:48:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 515A160ABF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796770084;
	b=LRx8CMLgosktBQJrcEpEpYgmietUSBOSdtiyqXkwcULBN+2+gLkTWnvFXxdKzjdP8wco
	 sEAL7XXF+9F+bpHFyv4p6UDEor1ZUZOhQ/sLrdN0OMWwBU6EoA7xAncOiT1HKzwDam5lo
	 PiFWMpPmjNYiXDbeqaX0a+okkhTWlkf13s7thfni/0y2XSxmdimk+8xPMrahy82d1a6JW
	 86zVwPwGdHE6vrhOF3ZwY6LxszbNZ6NdblayHqBedLImmk7kaSazu5tyFCf63fAZEIYQd
	 cp+tMvRx6rWSwJ292LwaiDZ9tRdfqwinju6WUqRm1j12+4nXZO5hC5Qr2JzKyZqIO1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796770084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vatgslWWyFdvPrN60HnaS/AYyO5wU4jEAOiCw/l7raw=;
	b=OgpWA4Pv4HkAOZAIXwK9go7743DXienyYZRuE28OViBbKcdRGao7/7kH+zVUVZKBDKIZ
	 7MasvX6q/J/isWEGP3N89Q4HmfIPUgydyeMTHX1XJQNW4tOdDTECMjztXE+LqQ3ozk1aU
	 MoWnGTOD7tdkIfN6ugf9qfSitrKJMdH3UgT4urnwJwwR5PHi9+4vVWpsvKHvepGlfiCwU
	 HttMMEijJ/BjwtW4aBDJQmZzfhe1ZZ5IWwGcXUosvxSjDQ22xfiqBKBqL2atp4Kp82OBz
	 2cdpXEqvV4HqvhGTaCNZxceIijCpNnbRh+Joo67CqynUzxy+Uw/Yl7cpGuRQEtnJ1sA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzIBr0UZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796770084;
	bh=vatgslWWyFdvPrN60HnaS/AYyO5wU4jEAOiCw/l7raw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tvZK45lrgJ1qKe4GliVC5HAfwgB8xmRuF0Wd2rdzcxLAUCkieHdOhmGBPbocLzuYt
	 c3jD6eO0a7/4i7ekH/UboNxtCszf3qe0scCGNxyeGMIn+OEavlqRqMgjjZSAxUZlbH
	 9c5SbcqwbUE3hvE3ZZDYAKUFkywcTMKfiCMrTfGQSijzsshWZYIr4AE1QSicVdAE4G
	 gTcqANrdN7lqaHIZAzsDHUKCaGu/qoqx9tOxiSf2H/u/FIp3dxEBXsX0da8btkJHaB
	 N1/8coZ0UxtPBm5OMX6mpOxQrWHJd6y2jhrwJPlUZFJmdLZHkIidov7qmq8ed4Xs2w
	 etpb4YMgo4cSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 515A160ABF;
	Tue,  8 Dec 2026 22:48:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 52BFB25C
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 18:47:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3878C606EA
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 18:47:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gjMaePtbW4Ay for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 18:46:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C5F9606D9
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mzIBr0UZ
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7C5F9606D9
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 18:46:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 01C626023E;
 Tue,  8 Dec 2026 18:46:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B6B1F0092B;
 Tue,  8 Dec 2026 18:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796755616;
 bh=vatgslWWyFdvPrN60HnaS/AYyO5wU4jEAOiCw/l7raw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=mzIBr0UZgImOOOw1hoRtTgjPh37voPGucZSDA4utItx7gtQAHK0sRssruBXL1dQe+
 TX3FskE/tDQr81sUzSzTX98Gg37S6osHQxUXpDi9KRP4oWoBi/ndpU4pAREA86sEJy
 +GoASYULC9JW/1cqwAk8szihC0yQyKn6WXU2qG752eUG4eIXm/v7MdaOc/xJpA5S+m
 Mgu3s6mJ5d9Pl12iDO994JP8FU91yH4WBpG1pFNjeeuO/+Dr9AplsUwLPdYxixyTMH
 G3slMbrRaH3ixuOnMe64z5Jfir7uHTwDfScuubM2XXCh/po1WgJri+MadDLYd4ORKx
 Ef7ly8Rb421rg==
Date: Tue, 8 Dec 2026 18:46:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH iwl-next v3 1/4] dt-bindings: net: add the Intel CE4100 GbE
Message-ID: <20261208-lustily-shortly-7d296a51a600@spud>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="c8PW1OuD7wz+wQ08"
Content-Disposition: inline
In-Reply-To: <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>
X-Mailman-Approved-At: Tue, 08 Dec 2026 22:48:03 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--c8PW1OuD7wz+wQ08
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--c8PW1OuD7wz+wQ08
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhQmwAKCRB4tDGHoIJi
0usWAP41LM6n3xxJ82gJH9HSOkN5cYtkjE05oAOyU87w7zxbpwEAtPpnAevHyAFu
EwnVlCnTNDYg1FudBV/oWxXon6m7tg4=
=I6+x
-----END PGP SIGNATURE-----

--c8PW1OuD7wz+wQ08--
