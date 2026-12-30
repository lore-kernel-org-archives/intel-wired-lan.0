Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C428606A696
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 02:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qWPYr2uu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJctCYAH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E70D380848;
	Wed, 30 Dec 2026 02:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4j-fL0qdZPPC; Wed, 30 Dec 2026 02:34:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6A21E80865
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798598045;
	b=tPL/KPqZOMMfI03UmJucqAkNuwMlPxcXcPX5Lnh7TAnIFCaswsWkiv+d8nPMLb/Dl9TY
	 mVP6J5vRhMrELbOp0n8GAOyz91r2XeF2EQZdDEAY8j5MZ+YNdl8FiPOpt3zOD6wsx4p+E
	 KoAy5mNCdpwFgunRDf1F3r37sDo927T+eNOGsakQmWUe0rQgEB9NZnf652kKRsScfWg3b
	 WIfRjl4Tkr8/tvYd4B1IjdCcNcGbuznvSCe0vL70KOHA6sG3YxFRLI5XbY5f1RymBI1cn
	 epvm+ep6kx/aCsNLTZK3Zy6mzSdryjFMom+u4OZltoacFsmqyJ08AlYtDufMhBB1H9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798598045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dH6/YUXvsH3jYLQMLdjzQVvxb+ifyufSgBTz+qXFl5k=;
	b=R6/gFkLI2av4SMVuVaGpZHLoI8VrloSapCIb8sBQdLvE1y+s/XAuAsOb944BhgCzPgwp
	 dmVmrHPwSl6ZdFh+iiE/MToeeucqMSEtz0CnDIMiAoUUMTlxjQxoWZnR1F/jZlQ1020lD
	 u57bNdq00m7eA445rG4/Omw7g8OE4N6pHo8lZKvY7FZKRbojnHM3Uu4YDNVSlhYkkMVcr
	 e+6yzQbvDipNr8cwBG1JpHKPCSOjPlXbDRacVSINJC6uXgNAH66Ormun5YpzBMEzMMe/1
	 ZK74s+NkkIc2xnyLLqdznoxiaDsgTM02X4bKCAlkxSfFY41/xmf5x0vsbfm0hjC+tgg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJctCYAH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798598045;
	bh=dH6/YUXvsH3jYLQMLdjzQVvxb+ifyufSgBTz+qXFl5k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qWPYr2uuduaBgLsIAeX9Saoe562O52X4TCgDHZUHrNGwSEg8lb66mmZ3ZrDysMlJp
	 oEy2AibnfIalhNiNMjxxykCutJLFy/23qgncjdZw1uDzq5V6sNejf4fDBj0ahwcak2
	 qbBKKRvmntrj3s/cutgNLNlhPLiD+TsBUt+JKagY3kW+m0PRYMhf8gWnzz6cDvhN39
	 yz2kAh9ULJ/93GlVIPgszZVAIKB9ED/avbtCdDS2DK7UfpkSq9nZZR8HFCzlUhCejK
	 NyP8HxhkQYSXJhXdvC2CeMYxSadUBF9HNLIgTcpm42hcAV6bDExaIk89N2GTCBuI8Y
	 YtrTcwKhho3wQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A21E80865;
	Wed, 30 Dec 2026 02:34:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 780F92F5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:34:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 69C9280865
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:34:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fY8oqLB0PTBl for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 02:34:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C6E1780848
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EJctCYAH
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C6E1780848
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:34:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9356B43D08;
 Wed, 30 Dec 2026 02:34:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C4331F000D9;
 Wed, 30 Dec 2026 02:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798598042;
 bh=dH6/YUXvsH3jYLQMLdjzQVvxb+ifyufSgBTz+qXFl5k=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=EJctCYAHoRjJcQNTIOYZ8Qq/DptbElUdGXXTxhKss+Ppk6IA2N+/NrijvHqgP+A1+
 dZra9Y40DNXpUdHLhNybtay7pblKekpTZXCl4FLWZoMvppSU+sMqWQpYO24e6WKIgV
 nb3ibOL5vtKTGijN8Hw/JuWX/tRIht3IhykSrxXubc1fOxtYjvHS5iADO3uw8zWjaq
 FB56AaIkTeT8SALo9TKGt8pFs6AkZ3YEq22laGNUlBy1LnBSzEEMDWxXrvNgPu0xx+
 sLXEjO3AtQnZM9uk8AcDXUom1dYxknx1T+UWl9XP8LAtaDXU1aZQ9EI3s+XHITjgLv
 0JI13cNAdcxjw==
Date: Tue, 29 Dec 2026 18:34:01 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY
 type dump
Message-ID: <20261229183401.4c7ef7c0@kernel.org>
In-Reply-To: <179800897210.3075337.13439309658448023989@gmail.com>
References: <179800897210.3075337.13439309658448023989@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 06:56:12 +0000 Alex Guo wrote:
>     It has not been reproduced at runtime. Compile-tested only (x86_64
>     allmodconfig); not tested on E830 hardware.

Someone that does have this device should probably properly test 200G
support and address all the bugs at once, not this piecemeal LLM stuff.
-- 
pw-bot: reject
