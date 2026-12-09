Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A104606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 09:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kona19Ms;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCeJlrzJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 255D240437;
	Wed,  9 Dec 2026 09:00:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RayO_6gqLSyk; Wed,  9 Dec 2026 09:00:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 620574040C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796806813;
	b=NiB3vZCgZxe06A+jao8nsXbpg3N7Oq9PsYAqBQltU+nm3Kz6fmHmJK7qUJSgAqi5P8jD
	 c/QN6WkrEscLKF6Xm6D2P0Z3tjVOWcG/MfCjGzvo+SePyNMyddeOJMKT1fhwwp9D2n6iw
	 h8TZtwbqoH2EzhqyrD1W8IxhR6XoKDDeZTl7tqECB6dsTdWTnVmJtBM9uNcsHwLRG5wcu
	 R/9abKQmIAdZJw+jzX3eJtLWIuuZO3v4efITpw6bCKCrvjoSt41uixSQ+BAgMhUGV9BIB
	 pybClAAalCi9tkeSdmLMETlgd9hGi8r30U+4gQ5FKM64rOi9GK4LtNtP0bqMQ07K44A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796806813;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=4YoZBGwxUD5VNpMhRChUzRclihFm0Pa+cq87r2wtEc8=;
	b=AS4iig7zQTnSOx8txNyES5e1+7eI6uV+b7o+n/MOqazwStZgbk/8HuJbYE74zU31mnwO
	 rPslUz3byaRzjgHPamqR3xqiHC406GvjSzgcz4LwyiMl/Gb9Xqe6g1QmYIWqz3CliNFsj
	 npOlckTU0X9w5eqJYaWWoDZ4iWUldFMVO86xiGBSFnSgkHFCr/EX+LKzbnER+CGhmltFF
	 Fgeig5ySCBbxRD/8Ne2KgVOwGqIhXXb4r7ItlgGKKP3RFfGlk14JvRcDG6gRqy+4NFCKT
	 IjOZ6reftGG9lqj+mLlogFmbLhyR1vK4ZJv1ZYMo9s+VOjzNbB6o8lLy0oB19WbyD0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCeJlrzJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796806813;
	bh=4YoZBGwxUD5VNpMhRChUzRclihFm0Pa+cq87r2wtEc8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kona19MsDfD+jBRaMhlWiovHbe4VqF0PP58gSXWujvFt4c1H1/8BVBmnUP9zD1gdU
	 ibVTZgaiLCpLpiVy5r4AgrzHwrc6+d0dc2U3l+sVr/Xx3m6SU+1dI4LpO9ie1UFbOG
	 7eeWe3dc1LjWB5UWWCuDJSZbcAATSUgBJ93r5c7oIByvXwZ0+r8qa4nGuuMuB66/Tp
	 O35en9r2YXoBf+UOcxLdTbtZTYMkGjxFvKIVMTeMwxkyT4CrlMRs+XW4zcgJe/EUCI
	 kIV6WuW/6AP6XOcaJHcbYt7qjTk70dO/W2n9sXYNcIkO4/aAxOqiZIKXrShlnoIpuM
	 qHexcyidbbTww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 620574040C;
	Wed,  9 Dec 2026 09:00:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 481F94DD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 09:00:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2DD9240448
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 09:00:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Aghw_o6h3agm for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 09:00:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4C3BD40426
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TCeJlrzJ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C3BD40426
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 09:00:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3BDF261DC9;
 Wed,  9 Dec 2026 09:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E27F51F00A13;
 Wed,  9 Dec 2026 09:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796806805;
 bh=4YoZBGwxUD5VNpMhRChUzRclihFm0Pa+cq87r2wtEc8=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=TCeJlrzJW3ubvB7dO4i9/Dkci2lwA2JiU13ME49a5N9P77IJJBVR0DXvexKrQYMua
 avuVtHh9VJ3p4wGalq3Nu4czJu9gvCaC8c4IsvvgQsjxrXFsYKszmNacEf7QaALylE
 rGPfVQU1q8NYQYJ1LwgrfZi1rk4DfivxdUz1u2e9fo+1aMB85Q8+RdRtAnWVEin9hK
 ceLZpu2D9jY1gaQeVSYgaanu9pU6pKq/7eUyIc+OiCxUjjy91Mb9ZetMcPDJ3/b8od
 Fub2TddlDYqEwC42l5ky31EAiRcqDI0v6HH8gSvBpiqz4W781ZLV7XYF3dNwkI3/Vu
 lsAUeyrSTIJRg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 D3BBC3808236; Wed,  9 Dec 2026 09:00:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179680680464.1730333.1171661952182910735.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 09:00:04 +0000
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, andrew+netdev@lunn.ch, poros@redhat.com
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 13:48:00 +0100 you wrote:
> These are fixes for problems that are already there upstream, found
> while working on the XLVF series for ice and iavf (more than 16 queue
> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
> for net first.
> 
> Patch 1 fixes the queue count passed to the FW when ice moves VF queues
> between ports of a bond: only the queues with a valid TEID are filled
> in, but the command got the number of all of them. Reported by Sashiko
> on XLVF v7.
> 
> [...]

Here is the summary with links:
  - [net,1/3] ice: move only the valid VF queues on LAG reclaim and reset rebuild
    (no matching commit)
  - [net,2/3] ice: lock VF config while changing its MSI-X vector count
    https://git.kernel.org/netdev/net/c/3ce88c9ab2ca
  - [net,3/3] devlink: make room for many nested instances in a dev message
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


