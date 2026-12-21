Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75306075AEF
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 19:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7d/qmt2j;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=HQWx1TqP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 953EE4051F;
	Mon, 21 Dec 2026 19:05:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3oYWIPf_pT0R; Mon, 21 Dec 2026 19:05:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CC9C240521
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797879914;
	b=l6da8+y/r1tPCouw7q8Ak7lsznHWs1PorZ9PrT9rZWkDlerzPVnbSQ7gQnMoKFQtfuDr
	 saFj2rXkGNUNlNt03ksW6JgYw2ENDMicgMfyGc0bSnSRy8q0yg1asmEKazR6MkTEYZd2S
	 vR7MMZVVMgCVW22/9/uU9ADzjbFZgHjLGfiLJllDkV/KVQ7cMYikytx/7g+VYb8cqyMPM
	 HgaR2w056xkzMFqErokETMpfWU5PXlTheFB8SPACv2SAZadis8ZvTwQIG6d6Of7+9NDHZ
	 ptd7wQElRbIrdcvBZOSxIu5VKHvNa7pASYVCRCYVBGkWqb0VEoATp1G5aqN6Pb1Fq5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797879914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
	b=eeH35Y9dEmWTBvSvpmQOzFA3PYo5CbU6JbagTQ4c8jbZQWM3m1OtBstzpsirtSQlONpk
	 SI5McqCw3HcILm9zaGicQxVZoLAfP5AJfza19MR6ZpoVGvtgcpLQHNpb9stRH8ZM0dqjI
	 UOBgxZTjJEYAkBaLm4awRQU5vpDdLTqLYUfJMxbWUODpY6g2cCeXe4utOwQB5vAPjFNfU
	 9hOjRjrcpcZKDG90BB6hHzEOGFhgR4VpGIwVgPV6flZt/W5DeZG+B0y60mk5COG3BPvnX
	 vtpsHlOrR9lsZCOWGn2ugm98gCKeA+xcWaHrTLfzLbj6tgirVQ3Q7X7lW+MKP9eY5gA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797879914;
	bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7d/qmt2jlmY2nc0jr1ty0GucPq77YEIaZtFeRqqM54ApNPaXfoicilW0n76DQROu5
	 opZANw1ABrc5dHSlesoBgdWybT7VhYWT2j0yaBcFyzS0Gb1cf1HSXdcjM6oh0HXbsW
	 tJ0T+tFpKX5BI4CT76SE3sxWvPJp067gYrReO1bZ5crsxq1c7luusY9JY4WR5UkH78
	 HFasq0AkrFVrSPU+auoAjm84vt9FTUXlr673tIquV7ewtD3PWkuXQoJqe4Q1KxVWc3
	 9Taju3tqfyYHZ+CzYEnwaBoY+/HaEtGynwjDqnFIWbRRFva537VsSb1cD5ILevsU2X
	 BB6vZG5n+s8nQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC9C240521;
	Mon, 21 Dec 2026 19:05:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E6B27F3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:05:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CCA8B80D80
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:05:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gFKLxWPKKdNH for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 19:05:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2070E80D6A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=HQWx1TqP
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2070E80D6A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:05:12 +0000 (UTC)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b9c2ca9474so914117a91.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 11:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797879912; x=1798484712; darn=lists.osuosl.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
 b=HQWx1TqPRfSJlBOgVz6ttK0ecghQj7hVtKpvn+r6cVCkOOpJaflsZVT13hotUJSYkt
 SVa1CYZPeUumDSnNehYd809s2VVOC6El9KuRNIDWLwYL2gvKTpl0ZfLP2o8XLBt57kLC
 gUeCUJ6Cr3Qpvnz9Y/PEtAb76nQvaiR7TBTxK5ahU9qyvpGebvXjMDDc8PEqHf1m3/+p
 QVi4YMAh+zWXP8CvuWJBAGUOzB5eFYA1AWY8EW7Qe2+XuNLBY2G4D41PCdGA0H8QHSpE
 B54UNxlP2zP09tevX2boJfrJlCkvhJoHoN+/tYtcP7t59hc4o9nnm3euf0Fae4FX9EQT
 VqnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797879912; x=1798484712;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
 b=2J6z1Zfx8Ed2a9zCas7khXXEt0NJmOXD/ekXjkWKt7VFYWEpd8fG4aab/aa4V3bGzx
 FM/yLCTAMYpVZTDy1K47zbNljd0poDVCY/+1EDC4W2+ukbbGs5GahAuYV913535ooEoc
 VBLz/IVQg+51r80O5uBAPHl/YZkPwOOSPSK4uDxwjJl/63RvXYegdFCPb9ZLr4S5Ct3W
 FAtKe5GtITkaqQhut6npMWhzRfCTtEqHar6LIp6FYiERE9yv49vzg9dts9t2RiNwyDW/
 ew9e8lIrzm++PocnihrXUtzqjEE5i4TLG14pUpy19u+cfB9Hc6Xor9ey3U3hlDaPlVdN
 Kaog==
X-Forwarded-Encrypted: i=1;
 AL+hErE7CpKqVCMCSbDHiG66u6gUBY3jZk/D1TZ8ibGgrRgrEpjb08iiKc/ImvvnuQxdYNoCSHWAKTT3nrLX/qoQIlg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFSGq87VnU5Er/PYo8ewCW8EmJqU9FiCccmqEchStnO+DnQmapt
 8nXoC0xbNdvWfLykQSbIow53hinYh3bEEDujXf0ZIzYjH0nblf1FTy8uo0GEqABiD8g=
X-Gm-Gg: AZFdTZd0FmS44vinbQkrC9mFJA//GqFbCgqtLfIAgllaTkBRvoCeAJkKP86jihMXN0P
 WQsu06mC/Ce17ClQqAVCyqJQSlOjQeKOLBxpMzZkKMhT1Om7MvnxaNgywwErVoWRkgksCqxWi+x
 Zdb8XLjHaU7ZJRhxSH2H36J6Hkh9guFZRYA9xh8w8IJ0I61N06TM71toWbacHHB9+D9qYugorGK
 qlP9oxtPbNx+d3ndK/vErgpSw67V+1UW+sb6a2IdDCTXj8w9NsRvSa5v99X5GFgHMx4N36prOpC
 Tj0BhJ0A0j3reI0Sjx8ANV7oH3FrbdhhahHrmGhgOCrx61gEMc76dge+u+YanOEgXqjFiTTtqep
 BJbK2Uq2OwWpQGnqYAw8Wd8z5ki0IhVAXBuixz7OGDvjpe7rgPJB+VIhBVnsxQhRFfJlMc6kU6o
 nvEeX1997M8Au/Jlszy33KvmlYdwPReUYCm8hns1iMKiLH6WZUD69fgdlPmMbXDoQ8IxFIT8uQ4
 cIM/p8EQtgoKjLW6DQTnT3AZtjXt6IcHDn8kt3UnHvkMH5WYF9hWz/ruE7UcJuZL8bLK7psbiqA
 O0JDeKpG35y7oIr4LfzL+vQ7hAVMgQKpwR9x4ZUi6QnsBhC/u5QRjPml90K0gh2912FbMbKiEXc
 VHbKXSUaeYHbQn0Mo
X-Received: by 2002:a17:90b:5404:b0:3bb:72b1:2446 with SMTP id
 98e67ed59e1d1-3bb72b124efmr4030092a91.51.1797879911995; 
 Mon, 21 Dec 2026 11:05:11 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net.
 [75.157.214.184]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a9a72c6dsm13414706a91.11.2026.12.21.11.05.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 11:05:11 -0800 (PST)
Message-ID: <544085b4-e743-4ac4-bf89-7b1ac2599ca5@t0.technology>
Date: Mon, 21 Dec 2026 12:03:45 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames
 on AF_XDP Tx rings
To: "Temerkhanov, Sergey" <sergey.temerkhanov@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 "Karlsson, Magnus" <magnus.karlsson@intel.com>,
 "Fijalkowski, Maciej" <maciej.fijalkowski@intel.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
 "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
 "Keller, Jacob E" <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>,
 Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-20-gsmecher@t0.technology>
 <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey,

On 2026-12-19 05:34, Temerkhanov, Sergey wrote:
> It might be worth checking whether these NULL stores can become visible
> later than the values for the same slot that ixgbe_xmit_xdp_ring() has
> republished. On some platforms the next_to_clean store (a plain store at
> the end of ixgbe_clean_xdp_tx_irq()/plain load in ixgbe_desc_unused())
> may apparently become visible to another CPU before those NULL stores
> are.

Thanks for the review. v4 publishes next_to_clean with release 
semantics, and uses an acquire in ixgbe_xmit_xdp_ring():

https://lore.kernel.org/all/20261221183927.15351-20-gsmecher@t0.technology/

KCSAN reports nothing on these indexes on an X520 (x86). Still, we're 
retrofitting ordering onto code that was written partly without it, and 
the requirements aren't obvious to me.

I believe i40e and ice have similar issues. I care most about ice, and 
will tackle it in a follow-up series.

thanks,
Graeme
