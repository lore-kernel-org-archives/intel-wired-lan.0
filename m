Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067B5606A68B
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 02:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FwdOqpE3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBVPlFVy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2245605E4;
	Wed, 30 Dec 2026 02:41:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T4x75pEhbV6S; Wed, 30 Dec 2026 02:41:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2817E60629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798598479;
	b=Qx0SFgZHKKf3dPnJWKYD6OWNoeQZ6Mnhj17hJrQ6FmJEz2nj2PfFX3cfchPw2pf88ap7
	 EtzVTbPwuzksuMBkzvhcqm+3eMfQKa6U+o1NE/aERFGQsa8oHKDZhrb5hT88Z5MtRtxt5
	 f1DsQnFgpp/WL9mSkexFVGAQa1EQRXxoizbJ7rBkFRViA5jpwaG1NH0l8cWMLTGhqQGdw
	 nWu9BfEvbspaQE1VF4HV2ulxw+yEVBuBz+mvcAgXgRNlhjX59JkXydikBDb0UBKQoyEBi
	 mYRy89IDbzvfm/NXYRPmeUk9QuRIjTO+J4pklOQXbXutsow4iem16ofUGpFEDlg3qNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798598479;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=LAQ72x5vK1NZNpELMt08Ie8IeSimmK7w9dl6Qeyf68I=;
	b=bVgeoGTg3FPqxsORBPhzVXZTteqAwYTiaaH22nBOTAjUe8c+YPfjd3tNS9zbwdxtN+K6
	 nZGonwi2FqH2+8+tpnIn737BxzOWrCbmW/q1Q38EoEpyxsloLjbWYU1XhKpln9Sn6fjXe
	 pYxmuZqf+IWMrPqcTZRoFxrl7X80uApCeeyupi2HYWLrrANr7sIBp0qNSpGAGdEAcZSZs
	 fLyp6jlxnSjEmcNp9i159j9t9aoaPs/pxb3h0oLVXFIiWr6e21nXaaMOzv3mcNDB3nWqb
	 svgbZZxcGXuPw6Q4Q8MFq2+fZQ+2dtyMQkOav/FRyB6S23XT4AGNFkB3EjLjy8ia8/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798598479;
	bh=LAQ72x5vK1NZNpELMt08Ie8IeSimmK7w9dl6Qeyf68I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FwdOqpE3Ok9JomaGHhfAmZgSrkFPO0mfPScqWFneHyF8SweD4B9wa6mOU7pHDxR7P
	 5kQ1vYzVC3M1Pjqr1O/YQMzYui3ynBJzb9omKPa/cdshOnPLyfPa/GpP4ZisMbO9k2
	 4UCE63shN+q91arwgl9zX142DLCCqZGcD7OmtpfrvshSiqn5dH3ArBFvbNSKGhVqcl
	 BJTBJK054rOUGNdohxmHOmYCeK7xjkD5SXN+q4qbBTi7OeuSc9F6DCg0DFQvqZSPkb
	 bozioXIaPrBNyyHNIUK1QXkwMorck757ZWaYcPhjL54DVL2TxzeBZrQRuTP8NWesoF
	 xTRJmh+7omEqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2817E60629;
	Wed, 30 Dec 2026 02:41:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A55DD7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:41:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1BE0D80859
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:41:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ds23ckoOZjyT for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 02:41:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 628FC80848
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=eBVPlFVy
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 628FC80848
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:41:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 66CC54392D;
 Wed, 30 Dec 2026 02:41:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462FC1F000D9;
 Wed, 30 Dec 2026 02:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798598475;
 bh=LAQ72x5vK1NZNpELMt08Ie8IeSimmK7w9dl6Qeyf68I=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=eBVPlFVyb7DAcv72R66LDmKDCUXtc3y8h5M4taqYsfcFMo9FZaiEjCrdqS8kNYoSk
 YYHznkUkIgPmBlZky89+WgA5aojsCqj7stpTUERuGpmBNTKW03ZoQ8d9qxHv+1nEPE
 wz1jxl5DO+rNNDOoZdAVS9CuP4joZ3tCPEIWfYCO2UoGc/9kUwLtFCOmZlhj5r9lrh
 eqYFQ3uUNvUK5Ei/M/gWF0kJWcmDwc4oBLWCXf/bqy1oUjKzmbIueeh9MPckBfZsI1
 MYfLybLF9meaxdThv98EFrladzG+9hKcCPOPBLCKNAvEKFR8nRTfqfeC9aF1ebVSXl
 XyAkAuHKIz+Ow==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 3CDAB380820F; Wed, 30 Dec 2026 02:41:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v3] ice: set the Rx buffer length of AF_XDP rings
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179859847378.3146947.3096289558418609989.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:13 +0000
References: <20261222210521.55541-2-gsmecher@t0.technology>
In-Reply-To: <20261222210521.55541-2-gsmecher@t0.technology>
To: Graeme Smecher <gsmecher@t0.technology>
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 bpf@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com,
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com,
 michal.kubiak@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 14:05:22 -0700 you wrote:
> Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
> and the NIC uses the value left by the page pool: 3712 bytes. That can
> be more than the room the XSK pool leaves in a chunk (with 2K chunks, or
> with UMEM headroom), and the NIC then writes past it, into the next
> chunk.
> 
> With 64K pages, chunks can be larger than what the NIC supports. Limit the
> length, as for the page pool.
> 
> [...]

Here is the summary with links:
  - [net,v3] ice: set the Rx buffer length of AF_XDP rings
    https://git.kernel.org/netdev/net/c/dd117a2d3686

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


