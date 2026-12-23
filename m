Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91222606A333
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 00:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kbmJyJhs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuHqpDbL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69C1D80DB5;
	Wed, 23 Dec 2026 00:50:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GvCGewTpPOEW; Wed, 23 Dec 2026 00:50:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A08980DC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797987011;
	b=fN7mLnGikQftf7eJDpbXlvsKCNBdBOWfPyrOfzGm3Spg3ixuBoBnlYKMVKtqHUibW5QW
	 m0mMJ6VEJPaUUZCLldAnl61q2U0iRqQFS7uFdWqbZt7xDvHPJsl3QQ4sFjGZXsBerQDk8
	 t11+aDjT4CRExKKDcZRn645+tL5d4ujLMqZN0CYzOGD06LF+bu5u+dIS3FZeEILRbym7c
	 bPX7EoOGU/oz3rDpxwsRSPGnmV1/kiUEXgy2RhJsop6P8dt9+JsOSXTC42I6Gc/ikoubh
	 XluatuEEoVcJoaxYjupYsRrS2pgksBz6s34nCBOrK41RtZHK/HmLuu6Na0BceGDGWhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797987011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=6E830wSLESzrM+AXiyvgMvKNnIMXons9Oa9wmb7nO08=;
	b=mGPFZltf+LRGqTAW9VXZt2PaNpWYpNyOi6I0P53vGI+XLk8uxuMvNK9bt2ozGLu6zOOT
	 0bWeFqUveuEQ1j+ujEtZThqZ3ECHAd3CYjaRjVXo2UECe9W2p96TlIrgz8qpBDjTFcBnZ
	 V7thBx22W4OKn6usweHioAjgOjf06LV/wq9zCBiCIa4qJ02xtz6EuRPF5JVIhgmPQU/Ky
	 baYzILXwNI+TywTGaH3Wd5FhKf/BX9TS+lRZuH2BMYL5ZUVPxPvKNkaJPo7wvOiAypPe+
	 LQTlp8HcsIdY+jXFGMeF1GGydas23EmuX6OynyhMfln0zfMSwCRmlnK9HY4VKTOd9mg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797987011;
	bh=6E830wSLESzrM+AXiyvgMvKNnIMXons9Oa9wmb7nO08=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kbmJyJhsQoL8lm3u5vAGLTb/GoMT/Xn29lTQDjv79J9RGLiRfVBlJAqmQtsM3l4pC
	 x43QjDy5WIIk92iX1KiQ5SDZJrMHrkPJHAxQnYLBTLKZlJf9x0nqBUyEMwXMk3UupJ
	 Ko5TnwoBTkTmVFxAWbIznY61RSjhx+YwXfOU1RSsFYpOQYZK69hFhUcpy1F9PPO1t5
	 /+tTrmzqOCaIru8uJ5wR79ScNNlzLA0q89Nu2iClQdQE/saeThZQRJS2bvmB2xc/is
	 dYWl+8xhR5XyohoeOTnHyF6yDC1tJ/ntVqpLGDaeFt6IioUMwbgydOXCvOELepn40D
	 L2H3kj5tC6Wbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A08980DC2;
	Wed, 23 Dec 2026 00:50:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D5343F0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 00:50:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7E76F4019A
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 00:50:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TilJyr4Co4p3 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 00:50:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4422C400BB
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=NuHqpDbL
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4422C400BB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 00:50:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C9ACE60D6E;
 Wed, 23 Dec 2026 00:50:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD771F000DA;
 Wed, 23 Dec 2026 00:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797987006;
 bh=6E830wSLESzrM+AXiyvgMvKNnIMXons9Oa9wmb7nO08=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=NuHqpDbLRbomYw65SxamS/T68LOm6bIV4vRlFBzs7rCle6VqyEKCc7IZDaDlULPgW
 zsNH7QYMrJCSxbzravvQwKFs9Yf0MxO7hJ9UtNrd488x8vTSZu3gkkfZZhnmaBgxho
 XA/0W7X5JXnhU2xxHWFwzMYLKIMGzBDrUurY9CbGbuFLTAgq9lc1NRyWL/c0DzIt6U
 5L7pL+D+LVjGNHWQ1JJkJVIHzThw2Ihgk2AoppplROzW4RC2ORF7g5anEQa3h2z30D
 pj0IGAmF7hSRaD0OwOFkWgOpQXtl4QbxnwuXJtlVbHiAFiJGGTL61jbK/27p+66bxq
 SsX59DteyhLNw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 6FCD93808236; Wed, 23 Dec 2026 00:50:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v3] xsk: use pinned UMEM pages for zero-copy Rx frags
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179798700526.1381308.14084642394541759139.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:50:05 +0000
References: <20261218094350.962097-1-bjorn@kernel.org>
In-Reply-To: <20261218094350.962097-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
 willemb@google.com, anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 jacob.e.keller@intel.com, andrew+netdev@lunn.ch, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, horms@kernel.org, ast@kernel.org,
 tirthendu.sarkar@intel.com, aleksander.lobakin@intel.com,
 intel-wired-lan@lists.osuosl.org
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 10:43:49 +0100 you wrote:
> From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> 
> xsk_buff_add_frag() passes xdp->data to virt_to_netmem(), but the
> address is in the UMEM vmap(). With CONFIG_DEBUG_VIRTUAL=y, the
> SEND_RECEIVE_9K_PACKETS case of the AF_XDP selftests BUGs on E810 and
> X710 in netdev CI, without kernel changes or error injection.
> 
> [...]

Here is the summary with links:
  - [net,v3] xsk: use pinned UMEM pages for zero-copy Rx frags
    https://git.kernel.org/netdev/net/c/c7e9456f54e0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


