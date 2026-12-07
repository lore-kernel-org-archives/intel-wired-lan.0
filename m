Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6DC606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 16:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FPuuoPri;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fhlw9rxg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8A35810BE;
	Mon,  7 Dec 2026 16:07:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id soqHP6eM_H60; Mon,  7 Dec 2026 16:07:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4913180F97
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796659630;
	b=qrbfLTNz7mYo1GHN14wcCJv0kIdVFKVxJKPQxv2WSm8iaeHXIcgJvP1QK17WeiCM6CPV
	 KWDNFwkPJFsbu7qdDtKL8PRx3Peo2LpPmVAVXDITcDNt1dGiwyvwjiAmfC3Y1Nli3ZjJk
	 ZoSioegpvbBOmesjNe3GOU54r6CwfbKpsKcknWi7a5Haf1WbdEf2uiom0tOruIw0F/YFv
	 S7hHT8ApR69eKGyoonxwIIBD6ypGLagdpJjqYYu9iEGwIVlhO5yxBm7OgjJmRMUcKG0Ie
	 Z57ot1KVjLIR7Z05zdqpla7qRqRoKHJX9PuRDWQGUa1QfvlRprC/wpg/AahIbbRBk4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
	b=juRgrYfllR0FY1uPqjOM7/EKhaQomxA9GvVpaJ+HzUm76JbNmC9RD6Nv+aJ2EcH3g9ha
	 Vi9kPqmNHumXIyz9TICPYGBeiMeI9snZ8tXSoaDPHQAtsqsS2gBErhSDBGZun7mcrjgAp
	 gBNAU6IP/X6FVNLoqiJ54ftCKs3o1lT1887kQGkGKfNEnqUcnJX4ruy0OJjPSMdPEPMKs
	 57m72xdWVdZi/sNMMdSOn+rgB9BYJtslvAqxeIM86B6pGtq8mNHlTMBE/8pikMIocnzT/
	 6HPlwGtB4EPkC/iIMzNmhaL/MLDoW2zraNqZsmusHW3kKROpRq75uoRYq70NCBk/RXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796659630;
	bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FPuuoPriASYH3x41kc8dGzn+QpXbxKtHfm1akYwh9ub/+dpf83qV4AwuJWZrCksSD
	 x3JaN5BjXpiRLBnIPKjA/4/WHgj7DTZmPw+QmJjHVySKpoHkoBvXKLa9ZmcGx3nLcx
	 DWC3G1uH7f6sfkdOpeB8YAUlCSpLrLokef5w736D08356Fu5wBV3EFGeegs28mMy5Y
	 n9h21+lhGTYZpaOAZwphpFYpCOL7U5tXE9picveIlicDR90Y7Pmr59I3/FIXD0VoeF
	 WbQtfyo9i6Hk5hpY+ajSvRBbbm8XzuSukY5eY3MedoJWamYiq1pq0xp4jp1fLYCZny
	 RGNt8mUOtEaEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4913180F97;
	Mon,  7 Dec 2026 16:07:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F34DCB6C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 16:06:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F0F1940692
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 16:06:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id skqyppqLPn9U for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 16:06:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2F98C4068B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Fhlw9rxg
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com
 [IPv6:2607:f8b0:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2F98C4068B
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 16:06:53 +0000 (UTC)
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8dfd285e3b9so1021797b3a.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 08:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796659613; x=1797264413; darn=lists.osuosl.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
 b=Fhlw9rxgIncnm12Ry1r3d6zMEHX8MQ0wXL7nJcS59qMnWxbKbsAJ2PZO/+mWhQfLdV
 9rhh8fVYZ9ZgZmkO+BLk3vwtbSvUrycqMfHYS+dCwoy6gKjUjVZMbUIAhS0X4qys+YTc
 CpNwt/tS0urQDNzDyNgqz0BKHNMoUJniEThcFejRIKUh8TBVdbixTE9JIrSsRe2WKywn
 oeRQZ6WL21NIXG39iEcfAWmCoTKLfxXPL3RmV+UjfBv+Ub/lP38mZmlzjJBZ7xjiwqMu
 EGuvezr6/BFQRoOAz7J+85vSvgOZ2J+86D7dvqdBJtwyUfdj02WmPVUGNn1cIcs01gHt
 0v8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659613; x=1797264413;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
 b=L/MIi6oeKwQUvWvsuZm44hXVTH9giS4FLTwyrq9NtlLxw8SlUKTZnVd7DbTsd2660k
 Ec546WlfChbRBcpE/zQLtlJcS7mwyWnV1WV2UVth0eeqpqmekglE3oKvoV72K978cPwn
 8x77AToJ6X882zDGQSIhlmhnQp1cghjdFmd9KA4RPJrcGKUhVt6JzdUu6GMbo9iIgVpw
 iQvHbvtZ3aZHiizAZE/nEs/9n0KCPgTFRbjvuaaVAjatexLGvSC7PAc72Of0MH/aNXMl
 92LCP6YJMWA1uAxh9tHfm//Bosm5QUgNrjVIP8qH3nkZkuMHn1tC6lT+A7B+FIV9lREe
 rxvQ==
X-Gm-Message-State: APuU4Z+LfNR2abWjU/jFenN++DJpEW9lBcyhuH9GW3wwJjuvQUi0EkDG
 MSuUnoEdG/loNNEbRDKQFDC+oYDrCgo5Rn1VFEcTLZaCu0SoOeky4L+/
X-Gm-Gg: AZFdTZeXz9DFuLZYHZGbj0suZOSO1rqPMO6bVecBs6TSsM5IH64j4YSMlM7jc6gdtR4
 +fguJ+jfYtA/5OxJ7sbf/ZO8UBTWXI2/UWQZtkre7dJ1fnExnsop53tQO9BWpzu/qINnF0Mw6QU
 tjTxFtAr2FtcijYX5bu+XQQeajC3rtkdcoxoa5ozHEH4kS7EmxdiLTtUwygnRK5k8BgV7Pf1YF1
 9eKqfihObOVfI+1Rt1YYfQgOSKLpe4C1mjuKZArf2zLJi3fK60Pp/AS6VLvNVoTt69AAvDpaoE6
 PS1iLFwNdhbBTclCmxKaDW1SSB4/IlyPFki9gMgNswY6sRLgpiVC3IHMy7yR17CTuzwhEyfvXhD
 hcrkWlAjskUZYr167cs+njVhXWTIxtW9wyqFmP3Ooid3QB/mZUmZxC0ezBbhq/3X+CIpEHWLMtG
 xb/cTay39DKvRuz5wIRDhITfCXrZa+3jhQNqRQJZX1vwUh3uIZPdlbmTxPeP0WF4r9sWBr+fGUS
 ErsOg4ux52HxfG5omelXIUxQG4AF3FtQ2f7hhzz+sTT6RZ3Q3zJojPKeolOmffaD5p7veu8P9Og
 Cv69zmbwWzmV7Sq2GcHYS5hppcmy0e1HL6//NGn8
X-Received: by 2002:a05:6a00:3d42:b0:8e0:d02a:bba6 with SMTP id
 d2e1a72fcca58-8e0d02abf8amr4706794b3a.41.1796659612667; 
 Mon, 07 Dec 2026 08:06:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e0daf71c7asm2750176b3a.47.2026.12.07.08.06.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:06:52 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org, alice.michael@intel.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] ice: map 200G PHY types to a media type
Date: Mon, 07 Dec 2026 16:06:47 +0000
Message-ID: <179665960713.1196348.3940485650575641005@gmail.com>
In-Reply-To: <179665804477.1184304.5098156870738807181@gmail.com>
References: <179665804477.1184304.5098156870738807181@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 07 Dec 2026 16:07:09 +0000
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  ice_get_media_type() has no case for the ICE_PHY_TYPE_HIGH_200G_*
  types, so they fall through to ICE_MEDIA_UNKNOWN.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only. The media type chosen
  for each 200G PHY type follows the matching 100G type, so please
  check that it is right for E830.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on E830 hardware.

Also adding Alice Michael, the author of the commit in the Fixes tag.

Thanks,
Alex
