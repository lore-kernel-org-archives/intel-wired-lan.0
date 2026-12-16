Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555C0606A33D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 20:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Z9MnUoEM;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1wZlqRxE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A6118212E;
	Wed, 16 Dec 2026 20:35:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3sQmA-aZU-WM; Wed, 16 Dec 2026 20:35:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 090E882141
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797453304;
	b=tH92nyxgcZOsRsxS4UCOGLglBHqQCxMGJOflzi/jTbqmLxFfpCga60XkB0XghqXvqDsL
	 F9HSO8cL0Td6dyeHP5REXb0UQI+zhfvrBpqTf0qDAKYV729wUA9RtEBwp11T3SwjNStUS
	 cVajAA9T+K1271766eRg1dxxlAjgduj3lvzZ/b4f6byussbE2l1hlKP0bCVDxJ91yrBzq
	 aMcNHN8+FtuP4CCBVsjWPF3vq6Rc3O4bI/g5PO5HLoT5GP4JSreTBtQKHeSq5hzYN1lUC
	 0JWK6AHGyc7AoIMDvdYBuXZ+fhiPmb9gNdJtZovTWaZRRXyA9fDA9MdGL7Gm30hvgQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797453304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kUft6AyymQLrOGIveIibJ0RCm5afPfEJjph5MCQwVm0=;
	b=JRuQluyOC9vhAm0lz56AfTkK/8ZGc9dK+etZY5xNQyRzlpP1fvItl/EC7kpmTOGIk9Db
	 Jl2HSJyqkTigJgFlSIyeVFQOfHUOzvzjhIlvlICdcT/MjKViUOUBieRmYJOlkQAIKXGYZ
	 zZ6iFl86kKp9r8R96eDYNgulqZz/k+KxGSEbpccMILAzxZK6dZaxUWZ2kfA3chR843QI+
	 35XI39Fp39t/h//+csPR/OU7efPklku70LkopSXxUb8e3GOSIpqRJrApleFJRAIpWAVWU
	 xvwAWQFrAiKbPGcE/HbV70kY5lyj3AlaOzXYesGxgFjkFWP1iRMRy7dQK8Bb/KABbBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797453304;
	bh=kUft6AyymQLrOGIveIibJ0RCm5afPfEJjph5MCQwVm0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z9MnUoEMIcizkyQf9Lfa1ilb7zefyL0gUZqAWKLT7esjxde3hxiAMhtPvV6tjFrkY
	 dS3Blana0CYKbO/gEUdPRmu+pp055G/s1WpiGM/ROPhcEwCv2M/hrfdQiD46PRDQLg
	 riQRbhNh6/e5tQcME2lWWDsIJ9JvXBJEnRFPh4ilNo8U2sVD7Q6KptrM9dYNQqscz0
	 oL6HlZQ/b7wobAxNcVjq7VtSg9nn3clmL9EVqbwp1uD849uUJDK+cBjkJUsphSTvXi
	 iBUHlbzvHti0Br8T5/+m77yXgZrhIB9vbZB50VPlu5gMKrOOzPeK0mH3OIoSg/RU7+
	 IgqxT1Xnpnr5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 090E882141;
	Wed, 16 Dec 2026 20:35:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D781111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 20:35:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0EBCC4104A
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 20:35:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h3-6CyzL-WyN for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 20:35:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7DE4B4101A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=156.67.10.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=156.67.10.101;
 helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch
 header.a=rsa-sha256 header.s=20171124 header.b=1wZlqRxE
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7DE4B4101A
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 20:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
 s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
 Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
 bh=kUft6AyymQLrOGIveIibJ0RCm5afPfEJjph5MCQwVm0=; b=1wZlqRxEn+M1UIvgxYsq5hwtO+
 prFY/NAHwyqkt3HGH5tMyAXk27LPoH1/EN5BrqLRqiYM50+oprnK/ezGHclrGjxl4iaRj5JSCXPLc
 cotthAyJC/XWtMR0nT3uDND45dEttwtdsi1cx8vHJK0VF58AX+DsikF6yUBuoq/sltk8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
 (envelope-from <andrew@lunn.ch>)
 id 1xdvi0-005ZIk-Bn; Wed, 16 Dec 2026 21:34:44 +0100
Date: Wed, 16 Dec 2026 21:34:44 +0100
From: Andrew Lunn <andrew@lunn.ch>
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
Subject: Re: [PATCH iwl-next v5 2/4] e1000: use phylink for a CE4100 fixed link
Message-ID: <29c5921e-c863-432b-98a8-bdb660ad52a2@lunn.ch>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
 <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>  static int e1000_link_test(struct e1000_adapter *adapter, u64 *data)
>  {
>  	struct e1000_hw *hw = &adapter->hw;
> +
> +	/* Under phylink the MAC's link is forced; ask phylink */
> +	if (adapter->phylink) {
> +		*data = !READ_ONCE(adapter->phylink_up);
> +		return *data;

phylink manages the carrier. If there is link, the carrier will be
up. Maybe use that here?

    Andrew
