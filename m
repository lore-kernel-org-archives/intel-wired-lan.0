Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07606606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 09:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MVe5lXZK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQPAEZMI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7A56608A9;
	Wed,  9 Dec 2026 09:00:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kPV_AsDlsIE5; Wed,  9 Dec 2026 09:00:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 07D6E60879
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796806816;
	b=cb1uRy+faASUBI92hAoACPdaph1u/5Mf1jkf61sA76/TG6i/B6XQ2gAp6Q73g8NsGgjH
	 7N+4qQy69IJUjPqryEYOXemFONoWdZe6oV+Oy8gNim6eFuWYPArxTwDhQjFxm2/07bStu
	 gNjDy7u9mKQeiJnFB7LY6xbkTxAraFUny92g/u6OIF9Q4VW4nS52l3tnXitKZUkfVdqKR
	 +8/cm8HqjCk3d454q9xGExIgThcOtd+q6F6K6hKuL2AmB0oxb4HGaDLFfNJNMKiYQ4wwv
	 DSTR3/7xlB/NXTJtdiGC+dvWj5e0QgpJuoxwQCpYTCqk5pc8GPfMbRDjhF9+K2LSyHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796806816;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=XwfXdB/rAVY3jJCTD7B378OEY1nl9w0bx8tNrGCcuc4=;
	b=HCfSk1SvyUcbK8wgvunvfgVCp7iyAcoHkd5OdKwu72mH5qcfSR2vX8Hmh0oJEu9cZxGi
	 RNwH9wfO3qYoXm1KvKlhreM22lO8ruhMWy1hRWSKUf8TSaP/dSKcj4VIWB5+A2phlWgKC
	 ge0QfZPb5GFh5d/Njvw+8H2xxGETlV78q3ZKa2BwiLvSSEf3DZPvmJ3N6RnfXA+NYUBle
	 A75sejD+d6zHXIdR+zFW21y8Y5lJtijhy5LJARC0oIkMYuIQA1nTK6RpKHdp2QrFvqJ8k
	 PRCDNmhHlg2upXVD80pWiSqFd3MbN4yr/M1dFCNZYY+8Awn6Y70mKUMTWm1L6wOp8FA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQPAEZMI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796806816;
	bh=XwfXdB/rAVY3jJCTD7B378OEY1nl9w0bx8tNrGCcuc4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MVe5lXZKCghSc0OWUHEsAf0R5KyjL+nmityEcH2l7AuMiViPhqEKJx96GMsC6NI0S
	 tQBPN90ALDfL9NQI5j/r5k46O1l0wkglha6/1dIz8oJG7/aIxMy+iZI407OTIAJ99u
	 Ay7qRDr2q1+mh5QnABOktFosks7vJAWEDuRoOJKmb06VZ5kFGSSwzp15nxB7SRzl3p
	 iHv5oDeZrOtvjb09g1Qvr9S0iHe1m54P3OrNfBx0F8DVhDNpWkvCal+7seTEwayKoC
	 D9HsspcLdSKxjXF8g7l8IKutd94ZJHlZEkf4zNl4DXNeYf+cwWfBn61jkk4JBKtE66
	 +KP6v/syeB8rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 07D6E60879;
	Wed,  9 Dec 2026 09:00:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EA9FEA14
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 09:00:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D129760883
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 09:00:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s0iXqohrwseD for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 09:00:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EDDE660860
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QQPAEZMI
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EDDE660860
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 09:00:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7110E62046;
 Wed,  9 Dec 2026 09:00:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2709D1F00A18;
 Wed,  9 Dec 2026 09:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796806810;
 bh=XwfXdB/rAVY3jJCTD7B378OEY1nl9w0bx8tNrGCcuc4=;
 h=Subject:From:Date:References:In-Reply-To:To:Cc;
 b=QQPAEZMIpo5ebS3cwIPxxs4DE5sFn/QDVllNZTdRMgtEE1henE51squ0cWXqYKVhp
 7o9tAvouCZqDOrAWe3K8NX87HfERtR/8zi7VuZt1kVM1xjEnHlbjf/z7zIATw2eKlP
 5lYkS+VFCZxwa0K6XvMcaP33oJkt7Yn7KqP/IjVyLvIIHhJUiGzwy2FUd3Kq0M355/
 0xTIMOejzj8xo6E1EKnPvCzvJuCcqd3kTRMGPTBJ/6M1znpFLajFbUF2ZAATdTbydE
 DBZpGhPUDcSTafH49nbVaaRT4raNZYuSVb2L7hDvrLJj5GtFuJrCCul+8vyTx8yppO
 JXw/iy1jjpDeg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
 by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id
 1C8D83808236; Wed,  9 Dec 2026 09:00:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179680680864.1730333.9117882736445152358.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 09:00:08 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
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
    https://git.kernel.org/netdev/net-next/c/af03803be2c2
  - [net,2/3] ice: lock VF config while changing its MSI-X vector count
    (no matching commit)
  - [net,3/3] devlink: make room for many nested instances in a dev message
    https://git.kernel.org/netdev/net-next/c/ea4eddff6490

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


