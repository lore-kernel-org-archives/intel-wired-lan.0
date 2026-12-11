Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36140606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 23:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XqU1oO4g;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bQ9r41hO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1619760833;
	Fri, 11 Dec 2026 23:22:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NjKkhe2au3J2; Fri, 11 Dec 2026 23:22:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4542260B34
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797031356;
	b=BvrVaM3zAWZg1n371qvjTtOay88CGzdnAEms1VkgvZfw2MxDtl0yYdDSqWDM8Yrzb00g
	 H/a68ijsKjAzVzBE6PDy1JMNzHOT5edHSVbS/oObJeROfRJZWr6lFmSjWAoPUzRln+Aug
	 ShP/YNN2ZTvP06RUz6DXPu7aGRrSSFWAj0M0sahwsaWFwCRrUZb117NY7BLaAZAlPdjXW
	 oKrRVc0c9GYhUuEDFWMOXpTXWbxB7YjOLYAtp9anK3ypDux527PMuzEuWzLBsx9Ch1R78
	 EmanarqKtxRB6zU+Sk0Y6kTM7w4tqZn3kTqSFrv7sbBHf4TkbRI1+YTR2GvV3YrA1xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797031356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oru4jDh8MTLsW4g9eVQYrXYIeMqd0xq3buBpLiXlweg=;
	b=pciqiUS3C9etzcJIWL+vpvJ9XjCvFRFLWhElk5M1/kId5u0ak8RlgQW6Vk/kBiGExI4w
	 AS4dn02+aMddbGC2xvMBf3bN4cn7ZyjLiEqEfuHIHbJ1UYCWcDZH8dwQGylaseipoxKXy
	 YW0//Rqn3YuB83bH0+t3vRexAnyZOFoUcUeryNFIt8klUiF6IJyqRaeeaWHOvADq+zpI4
	 A5bc4kGlagrG5qSSbkhBoFXX282Pbg+dUOwhYZdvquNFv5+STASWlq8VWVlQNaTcM1kQa
	 Th7nRpiT2NJ+Yrtthm/3rEL9iIi8gvm/I/gTyFtjhNLk3lr6k4m1MFSOLo7dVhFom2g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797031356;
	bh=oru4jDh8MTLsW4g9eVQYrXYIeMqd0xq3buBpLiXlweg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XqU1oO4glOVoiPw/kdwgRRyocXRwsVeOCZW+phG/s4r8/RXvrYbogyDIjIuleRJCN
	 5OOEHhibX/XeZ4W20e1jh4QTZ67tE+ZGhpF4SrvtuiRu6jN9MLAy84aeYSSjGJZMFH
	 BZkM9qLnJ/B23CRdVbQPNKi6riF+RLKmYStHgv2vwj00aP9Ks/+K53q+fiFZra4XbE
	 xF199I5q4RvkJ6teTvCTXF3w68MXXPd7yR+mJDkyrTfWmW7SudAPBDqiVkDBqkKPHU
	 xgpjz9bf0I9ZSnxA29hajQldly7pMW9vJoNnEt+W6EK+CmbJBNUhHnaCsfKGX/ZUyt
	 uUzfLhO04SwOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4542260B34;
	Fri, 11 Dec 2026 23:22:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 11C90372
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:22:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EBE7E40C13
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:22:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z01TiPErQLcm for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 23:22:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1182540BC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=156.67.10.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=156.67.10.101;
 helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256
 header.s=20171124 header.b=bQ9r41hO
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1182540BC4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 23:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
 s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
 Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
 bh=oru4jDh8MTLsW4g9eVQYrXYIeMqd0xq3buBpLiXlweg=; b=bQ9r41hOns+qwHla+sRL6EkRiT
 ZMq2ad9ahlkWyrcMzgEiRLRGvQs4qUkdufBTWltB5sOcm8XtHq9R7N0P9kQth5OX7bcLMcIBzUnr4
 fIN4y+NA8w8OEvqwFaqqGNXJDagr2XTPaxUZi0fgIYqjNsDUVJoJP1+mgADiCyXuu4j4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
 (envelope-from <andrew@lunn.ch>)
 id 1xc9wO-004h3c-M2; Sat, 12 Dec 2026 00:22:16 +0100
Date: Sat, 12 Dec 2026 00:22:16 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
Cc: Joseph Telaak <joseph@telaak.dev>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH iwl-next v3 3/4] e1000: attach a CE4100 PHY through phylink
Message-ID: <e9718c7b-56f7-4cef-adcd-982bad7eec1a@lunn.ch>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-3-c9976c2047b7@telaak.dev>
 <CH3PR11MB5668955961397114D2AD64E567E5542@CH3PR11MB566895.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CH3PR11MB5668955961397114D2AD64E567E5542@CH3PR11MB566895.namprd11.prod.outlook.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > +int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg) {
> Shifting signed integer value is UB in C.
> Please fix.

The API states that addr is in the range 0-31. Reg has to be
0-65535.

> > +	ret = e1000_ce4100_mdio_cmd(hw, (reg << E1000_MDIC_REG_SHIFT) |
> > +				    (addr << E1000_MDIC_PHY_SHIFT) |
> > +				    INTEL_CE_GBE_MDIC_OP_READ);

Given the range of these values, none of these shifts will overflow.
So i don't see anything to worry about. You don't see any other MDIO
driver first casting to unsigned before shifting.

FIELD_PREP could be used here.

	Andrew
