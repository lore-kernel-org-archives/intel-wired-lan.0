Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA49E606A32F
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 14:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LBUghrKn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UynTUBfi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C6D2586568;
	Thu,  3 Dec 2026 14:52:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9TywLVxtklR6; Thu,  3 Dec 2026 14:52:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 47064864B2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796309540;
	b=e6Z/nXxcJV3s94zscDU/vS8CmAA7tKwCpeI+10M7zFaXx2rOTJoc7jm1N9fGmO7R3Y+Z
	 CJEp0dvzTtqUSoUYZggP9BgzQG7R8gRCZHRaABn/Z12amyT7qTxWWaEDWluf7MBW5IXgr
	 DPEyk2GU8TsSY561Tg7wlHdhREHVyI9pRVNi0gkVjKlHmJJ2C/FwZlhbvU06XXb/qHfBj
	 qw7EJXycvhTXjHiqTmLj0uZnbX0YN7GZijQ46ftf0EpbZ7ZIu8q/3vmHEzt+IcuyAOY+P
	 5nk1Jfncq2/eSjQgxhtMsg74AFZs1z/3l1Oh+FKvsjNYnLpwcHGtv9hoRLlAji4ULuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796309540;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vX+g9wR6T+D1sGMPwy5Owxz36aJm/z0SxvbkauakD5g=;
	b=ZKa6IZQ8tnHXcamplWBguQ5JWSkXVwNnmJhk0AaMLTGjVtAmwHMRM8vJo3zitS+0cCHH
	 dTmQY0Ad4tGNRz29JKTx6zLjk2V1glDMZvRQAo/yeKGZFFu3FTVulmdg8HBrLu5h1oMak
	 8DdKnelV3CsiMXpaGKAJ8RNmZh8yPLETu9v/XqnmbyF/0AL5SoRDiLACjzlP5kYyTGqcz
	 xyWpMCmKbg5gUfkFSiXsKxpJ+ntONqiX4cvUUTwVS8PrCDDTUMAKVho4rjfr1q4RN9BoW
	 cn5V386l9TlhfbQROZZBdyCg7S33p5B5Jq+iJxB/H7hLCA0NaR5of5HIKv3x1dBmKZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UynTUBfi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796309540;
	bh=vX+g9wR6T+D1sGMPwy5Owxz36aJm/z0SxvbkauakD5g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LBUghrKnbkvyq4AAnC57WOSq/sRZydI5f07Iww6FzR6MvgDyJrx57X2br1bSxQ8yW
	 Hk6Pzu3cSyDAGdy5JChuMmaRxCzLbdX+yeBArq9QHgvX2iKq9KTY1tLoP4Gcih6JXc
	 eLu/Usc8rU/irpQp82T2Usx4b69CEyUoZER3uw4Cty2WYTjYgKZ7AqbcakFaYKjLyJ
	 NTJigHdSEZZ0Lvg1pO+/I0O7OId1r0IcjW6gWGCrm0UnqDLud/SU02EZAnn5Ox8Adz
	 X43TEbELM1DSQikD6LPd6QkSQGIC45ooXY11EAHhYLXnbluCzz4wC1HOwl3ByC9B2V
	 K6cgjMiNyb5tA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 47064864B2;
	Thu,  3 Dec 2026 14:52:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 671C73DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 14:52:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6411C864B2
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 14:52:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IWuCqYehj3PQ for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 14:52:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B50F3864A3
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=krzk@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UynTUBfi
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B50F3864A3
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 14:52:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C1E36629C4;
 Thu,  3 Dec 2026 14:52:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39CF51F0089B;
 Thu,  3 Dec 2026 14:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796309535;
 bh=vX+g9wR6T+D1sGMPwy5Owxz36aJm/z0SxvbkauakD5g=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=UynTUBfiZd4OmJq+9/MU8qPRunkBK+PvRFmS87t9gavJXLZxvp2gJJSeNqnfLhR9Y
 bOZksA54oJwxSpJje1bG7tgT2BplDOxUz29TcRp35hCQC1SzUuJ+/nlSB1IIj1uW4G
 ewQpzHl5WB0NzJA9NSSxxdkWa/8l8Isl6Tws/6MEh64qxis/rccta2sN+Pkh4fWAPT
 w823BCSXGVzAt3iaUyHdEMUcF2f/ltlvQ+N9pHKFhtgcyErbBBn4SygcP7MS2/+B7s
 567vGfFLDMfYK0sRxTTALosepQCCECR/3/gfXWTAqaP75jx2uMH/W+CkLmG5insFJx
 G7KEA1DBK+hkA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH iwl-next v2 1/4] dt-bindings: net: add the Intel CE4100 GbE
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
 <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev>
Date: Thu, 03 Dec 2026 15:52:11 +0100
Message-Id: <179630953121.127483.54201531801061673.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 01:13 -0500, Joseph Telaak wrote:
> +allOf:
> +  - $ref: /schemas/pci/pci-device.yaml#
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: pci8086,2e6e
> +
> +  reg:
> +    maxItems: 1
> +
> +  phy-mode:
> +    enum:
> +      - rgmii
> +      - rgmii-id
> +      - rgmii-rxid
> +      - rgmii-txid
> +      - rmii
> +
> +  managed: false

Why do you need this? What is your intention?

> +
> +  mdio:
> +    $ref: mdio.yaml#
> +    unevaluatedProperties: false
> +
> +required:
> +  - compatible
> +  - reg
> +
> +dependencies:
> +  fixed-link: [ phy-mode ]
> +  phy-handle: [ phy-mode ]

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
