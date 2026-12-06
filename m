Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0195F606A321
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 17:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=D5kHZ5h9;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZrfesVe2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC3884066F;
	Sun,  6 Dec 2026 17:49:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xCQYAzyNpkbN; Sun,  6 Dec 2026 17:49:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB1B74065D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796579392;
	b=ESFiprsVXQwa8IDgFD/f2m/YXWFTXAPCDYkW2apBPdR1npaSUv6kBReI07eZWsO11rsj
	 hYAhwR2iJQGFVP1yjK0WP2oANTrKRKHpTGup62HDLKqXFbJnRXf0nF1hArNZD56ZSnpTp
	 Dnt+hny48YTsli80XIGCc3ZSbSR9O+FRLcOSJ2pJ//zxLsHTR0oEoFq3991zfX44Wtmi5
	 mYGi1wWdD+kfgzjClOTA06PPfPqjpw/fvW4ekD72dUMACjW8wu0/ouljFWFsyJjBKeQa9
	 4Q5ZkJg1V5rFrh1JYSP3esLdNJyjrpGhQv1cLmoeRNJ/rCeabaauUcnfE+1VGRWYXgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796579392;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Shmm+uiJGTNBmhD7k7IvG9qiAk+Sy/t8D9u3YWzXnTo=;
	b=stFFAZQ1LwcLwC75uR1bNPquS4/J4BTQeg1D8YLJ3UPUgLZx9nL/xszGmGlkzr/XoS6J
	 pw6dXwIXLr2xHKEz6Lc9TozC8WofuBzjS9VOPHVdnz6Wj0NoYlfsluQT8mpqi/xhxOEfX
	 4iLNr6rL/7QGJ+raP4NZeM59BEp/KXr344O+LzNS1dJ9144D25W4ms4Y3ELcrI/WLWRgO
	 xMeUHX3KOIqtRHFsW8HcWgQAt9UOvrNcrmvb8XnAmJZ/EhJkPmKHOSHdVng2zGyCLvLwi
	 Lv+3fHo0wzMW8aQyKl+P5BJcE6+2d67TIHgQvAlbMqZ/07WzpRyU5H4ikfEYQlROp0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796579392;
	bh=Shmm+uiJGTNBmhD7k7IvG9qiAk+Sy/t8D9u3YWzXnTo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D5kHZ5h9Xob6ZJCb7TIWIWC9IBFFE7vGNAzRPr/q3KPraY/FDfp1MkBeO4v8P3gNe
	 mYzDMahlTGa6Um62KLsf7nAMkyJoS+07UhHA1z5b/oOGnsTfDkrN++ltEKx57+n1jd
	 KMjpWXK8B1MwpNa8YlMpte/5sg1L7VU790iuxYxogu6admJ+iKHngv0rVzzXmHGDvG
	 x/TIwFQWNfS9zKvIfW4zbISt26CN5iYsySPfqoiOYEZlDOoffF7DZXckTXl1Jo/2Ib
	 sbJ/SNu659J5Prjv0rw6pBIu4w4f4kRzRLh7olEBTZuEUEHOm0+t7aAKLm7iBwQndB
	 Ynt9DkPTEfn+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB1B74065D;
	Sun,  6 Dec 2026 17:49:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EF8A31F
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 17:49:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4054340079
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 17:49:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q9JpWwVtDdeU for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 17:49:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CA3E140024
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=ZrfesVe2
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CA3E140024
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 17:49:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 9A0BB1A1958;
 Sun,  6 Dec 2026 17:49:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6A2B9601DE;
 Sun,  6 Dec 2026 17:49:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DE1A711EA16D8; Sun, 06 Dec 2026 18:49:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796579384; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=Shmm+uiJGTNBmhD7k7IvG9qiAk+Sy/t8D9u3YWzXnTo=;
 b=ZrfesVe2ZTuzBcxoPWbcS4VmtJ1l91WUbUkwIWV6GHyj+JELrYV+7FiL2XTQNo72qw2jEP
 6EZfF6E6pnLK3liXh6bBLqzypZhnw3RoE3etGi5EhxVt0l2NMg0GZZ/nsu8lz5GWNqxwUl
 DiggelSxE9RBEeX5FvE3aDlTRPy8al96Mjxx1d1Ls5KdFMPYAZw88c0oDYdIda7FdGrmMI
 wwQOTPZLBOix8/cMigOUYM4BW4O27fmAUCmQpsiLC51KN2OlaPzVFAUwIn1SHsjukL1NnY
 6Bb73G/lir3Tq8FSE4zeNF58HqzGLE7jSs3glOVfWSmkLGSvC7f58S5tTIyVvw==
Message-ID: <5939a896-5fe7-4de3-97c4-6e1e61cde55f@bootlin.com>
Date: Sun, 6 Dec 2026 18:49:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v2 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
To: Joseph Telaak <joseph@telaak.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
 <20261203-e1000-phylink-v2-4-0a8f80515363@telaak.dev>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261203-e1000-phylink-v2-4-0a8f80515363@telaak.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On 12/3/26 07:13, Joseph Telaak wrote:
> The MAC has no LPI support. phylink only disables EEE in a PHY when the
> MAC implements the LPI operations, so the PHY keeps its default EEE
> advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
> once a second while the link idles, and a link LED offloaded to the PHY
> no longer shows the link state.
> 
> Implement the LPI operations with no LPI capabilities, so that phylink
> disables EEE in the PHY. With them, phylink also tells the PHY when it
> attaches to keep its receive clock running in LPI, as
> eee_rx_clk_stop_enable stays false.
> 
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
> index 1ac21f2c18b8..a8ca9bb95a8e 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
> @@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
>  	mutex_unlock(&adapter->phylink_lock);
>  }
>  
> +/* The MAC has no LPI. LPI operations with no LPI capabilities tell
> + * phylink so, and it disables EEE in the PHY.
> + */
> +static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
> +{
> +}
> +
> +static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
> +				   bool tx_clk_stop)
> +{
> +	/* Never called: no LPI capabilities */
> +	return 0;
> +}
> +
>  static const struct phylink_mac_ops e1000_phylink_mac_ops = {
>  	.mac_config = e1000_mac_config,
>  	.mac_link_down = e1000_mac_link_down,
>  	.mac_link_up = e1000_mac_link_up,
> +	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
> +	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
>  };
>  
>  /**
> 

