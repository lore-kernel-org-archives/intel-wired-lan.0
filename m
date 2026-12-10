Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F93606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 14:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EpfSZhTA;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O7X2iQuq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0724F81F9C;
	Thu, 10 Dec 2026 14:02:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L-kEZFRiRuiD; Thu, 10 Dec 2026 14:02:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A216581FBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911326;
	b=CSpASYE3eMg+XpTSe/eF5GSbMWZBxcndD76ZxVSdmsob9TowsYWI4A16yL99GG8JRCRp
	 Pp1rOH+gOcH4cYnmsM7yuS3g0++kn+wA88hhO3/JN5AuqTAXfL07sx/ODc8kMHkMYB1OY
	 VWjnyRW8nMI7SJwymNUBQzMo/qcn/lfzzl5YcUwZmGh6k9e6tayMWGeJwKGvK/2UE124W
	 gTtgfsjiiHpvPP8SBrNTglbO+9r3JRB5fye0s2pDYwlb4Qf5hGMr3sE4wMVjRtyEYAJ8N
	 ODKU/Ws/4+mYw1bDpGHd98ZJTkHoiZUfmBdQXw2zwhc6Rf66iBdw4wRNuHiNmmpoHww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KSR7Vl9vg0hM1g8vweD5Q3ZmBxK+aWFwCgnodN5VD2E=;
	b=kDabcb6f1PnYfrefiZf+b42ZOlFILOESeGAebpP7voF/RHzhDPKk4BTBHbndBZ2DwbWr
	 +AQcP1QCYQFWYgeuB921cbZthU4AAvcuFvhMH60aJNOAEdQFDWBJPNPSLJEMXtInkYq8Z
	 tQUe7eP7rXGdTlWl19PQborV1AxKyGqJCa6ZiJtMwFwvQ7AsIcwSMgkexxmImseQZPU10
	 IPf6XIMO2M987Dwm4uNrzA9PAA32GMPrPFg7T8TlRQrj/rgrZ1sr+X0gH0vEDBpXCVi1e
	 CwCq7W/TF0AGSzjHMM0Z/BesSfDQAp4MEh0Gy0y+zsfHE007XddVQHY9ij3fch25S5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796911326;
	bh=KSR7Vl9vg0hM1g8vweD5Q3ZmBxK+aWFwCgnodN5VD2E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EpfSZhTACTE8GkGtIbzYNk3yNMGWuy6x1fnrQEqhBBE3a6QmHs2Po/8NsVRoPUoSP
	 ox5+1TDOg4LR3oxK/2Jl1aNgQVTzozY9LYBCSSqwysJbBuxmsgKe5PzDZID6k2jB/v
	 Slqs/vb8oH6GfJO6Dv3chQseK4jpbD/RZ06WsjypJk61YXRPUe9VxuQhfTdURnZt0q
	 23bPwhiNxI0Q9t5A2UntJWr6hHlP21TodWMFwyZjXB7+pSAYuldOIs0bxONg/0Cu4O
	 U+1jsGRUmCuyPv6SpAHFQy0DlgTaKFxpeVLbaNcJuF8zc/+Rkh2JzFlK1cSIyNEMn2
	 Lz9b2HZD4iCRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A216581FBC;
	Thu, 10 Dec 2026 14:02:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E5B6426
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:02:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7069260858
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:02:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f0Gk0dLBiiSU for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 14:02:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C4DF6606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=martyna.szapar-mudlaw@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=O7X2iQuq
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C4DF6606A8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911323; x=1828447323;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=KSR7Vl9vg0hM1g8vweD5Q3ZmBxK+aWFwCgnodN5VD2E=;
 b=O7X2iQuqYqLc1KM27Oji0U5a9JeTB0wD00asjxmMAoQjCRKmTo3Dvq4+
 7Bro3aemC7K6ZI/1wsR4CuMyflvNriOLeD8EGoE88q04wfWQKv3Zv7T0t
 DiGX9oClZWstDKgknvPdEo/texgc3+Z45McNIqHPfYXLqlQkk1ruGWgLX
 s4XxUz8fwufFzpaw/sAf/nWPp0YbSzayDZb1thqcOxanxY21kU1xXA6+g
 HQQoHhUvKGT3LpvrJ9qYTfV/WrjyzU/idnHHgeLbHodLxFxXA6OlJ4sat
 ZHKcxl/jBBQ/UWadLPgJaHcu826VE73IOoDnVwnaHlcU1JEv7qzwl5W2K g==;
X-CSE-ConnectionGUID: qGsdqDZrQQeAkVUnmFWdyg==
X-CSE-MsgGUID: cJg4EcQTTQmYoOXPtNrYBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5923931"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5923931"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:02:00 -0800
X-CSE-ConnectionGUID: gRzZnISJTfK3/mxCX8pSAg==
X-CSE-MsgGUID: ypmICg8FQouRSeEKtruMcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17545335"
Received: from mszapar-mobl1.ger.corp.intel.com (HELO [10.246.17.83])
 ([10.246.17.83])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:01:58 -0800
Message-ID: <be122714-75ca-4adf-8f17-f918b54200fe@linux.intel.com>
Date: Thu, 10 Dec 2026 15:01:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 0/2] ice, i40e: fix info leaks of uninitialized
 stack memory to VFs
To: netdev-bot+sinfo@kernel.org
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
References: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
 <179690142934.3307.13704501275293132204@kernel.org>
Content-Language: en-US
From: "Szapar-Mudlaw, Martyna" <martyna.szapar-mudlaw@linux.intel.com>
In-Reply-To: <179690142934.3307.13704501275293132204@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HI,

It was found during an internal code review and confirmed by code
inspection: struct virtchnl_pf_event is allocated on the stack, only
some of its fields are written, and then the whole sizeof(pfe)
structure is sent to the VF over the mailbox.
It was not hit in production and there are no kernel messages or
crashes associated with it. The only effect is that stale PF stack
bytes are copied into the message received by the VF: the 8-byte
event_data union on reset events (ice and i40e) and the 3 trailing pad
bytes of link_event/link_event_adv on i40e link events.

Thanks,
Martyna

On 12/10/2026 12:17 PM, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.>
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
> 
>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

