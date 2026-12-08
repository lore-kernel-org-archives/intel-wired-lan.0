Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A89606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 14:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=eEYh0BOd;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a5S9vtOj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD5546069B;
	Tue,  8 Dec 2026 14:27:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yq5P8KEF4Cxg; Tue,  8 Dec 2026 14:27:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D16D60685
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796740060;
	b=GCH1ygR34xNDeHxf8aAX0bhMObj/QhzRLuISZUa+U3srkmFi0gfAKp3epA4RmeipE8g1
	 ++AAWMoaRPuQUe/58KE3cmskWLmqUx4oH2nA7wh/opSVGpMJ9gSpIYs41M0aRA8o2DScv
	 DMemespLG+XwJXUO3NZ03MiT69yokl42wH78t26LJwzmnPVoPO1HXECThHYSXfLtFHdER
	 sd/EZN4/RyjbAO0LpvgLNoT52OqS9wGy52Y0zvS0e+vsLGAUGMlLb06xCd3/gbCkZTfpA
	 B0doqXFUVBf0g9q3OPlNGqZq0chsfFXUpuqmGspYUTtrKJL43idh3TJG6+s3+LcCH8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796740060;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rfoKgb6ImFgLA0n5ubIE3/67Aq+9pS3rj1D6fMRGldk=;
	b=RiPaehi0mZQvoC4jtQrZdPv5Tp5wedazhrhz7hv784q2J2R5NxXuIlk3s9wiGM5a9Fit
	 JPspOsHLsIkLvmlxe1EAPF6A+fDLiP5Dnx7BtnT0sKIY1JIPQIVsj7ePT0moGZjDPX0DB
	 K4WWNcHeX1fjMbxqFtOP90npYum9480nXwQoAyW0Pbav9tUDz5PZ63kuWUm0ClXgYESBP
	 ZUlbXR/RRqwehz6hph/SMQtBXImi2Wr1oFgKCobkIe1Q95aiZOK9w3tjVTU1dV3qSIga4
	 nU1pHS4xIVBjUp0Fz8RLVsp/wD1qHWrJo0wUW53IhKiG79q3wuXNhPfalqlpPF6T9uA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796740060;
	bh=rfoKgb6ImFgLA0n5ubIE3/67Aq+9pS3rj1D6fMRGldk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eEYh0BOdPfthBXJUtoIdcJyumzCDGQ+VJEUtrs06ZsRe4e5WWQjObPrK9W4Fxavpy
	 qIuRG7M7mmguGVOYvpkk8qonKQyQLltPbyJjl9i2dUuH/JoqeHr5w+VWsiYIvIbKZd
	 AOPGf8EG/YZwPBiE3D7V+UggQdBdNNlnqAMNUjYCCt2HBtXj180LoOlTtPRixGMziI
	 VrHujSnLtse6T8hJ+aT+AUQ9Pe/qnNjvLEnMkY8CzWyl9hIWCagFwAkjaXO0WqkkSC
	 cb9sKP0v5HrDif7hbVrhD8NdQ/q/28E3W4H/6SrhKisXcR+SnwL1b9Dl2XD5dhkKoJ
	 YB0HXndXUFv8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D16D60685;
	Tue,  8 Dec 2026 14:27:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0817C317
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 14:27:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 05CB8405B5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 14:27:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OlrE-QDcfmX9 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 14:27:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BACCA400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=pabeni@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=a5S9vtOj
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BACCA400AF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 14:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796740055;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rfoKgb6ImFgLA0n5ubIE3/67Aq+9pS3rj1D6fMRGldk=;
 b=a5S9vtOjl/vKXSjKLKznZB4v1scqKIP30WebNo2q6kjSEz4ytHDH1nR8/yP4NCwyeYLpBY
 PTQlMI5ZAztwqW021sxfjpauxuBe0iluisp7u/HlGIv7ry/U5/Dwm59nmQfVPr7shFnD5N
 +5/FTS+DCvvYq3P+xRVpUVK4R2QreIw=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-241-HBPpgJr_N_mGUv56LOdGtg-1; Tue, 8 Dec 2026 14:27:33 +0000
X-MC-Unique: HBPpgJr_N_mGUv56LOdGtg-1
X-Mimecast-MFC-AGG-ID: HBPpgJr_N_mGUv56LOdGtg_1796740052
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4a589b28bddso2862526f8f.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 08 Dec 2026 06:27:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796740052; x=1797344852;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rfoKgb6ImFgLA0n5ubIE3/67Aq+9pS3rj1D6fMRGldk=;
 b=cKf5iVfbXb/bJw9olOQh5VKLrgAjqOl1eZ7/kmibPRFaa//3pkHk5iJr3l/RxNOLdL
 v457aCStFOKzd47V0wHiozmoF6ZahcAhPIX61xquakN7P+C1DX8kxbLXvsNiJ8GuvS1s
 GtPAhYOT7IbXC4Jyi6snOx/7axUhoZ+DyWzNZu90UKJe3nMZieo6pj1FGzRLr7vmqC0Z
 hmkfAYIsHbsU2ytDOIXJzcFqSqw/2RyqLTjD4Vp3l5N1EZNiLr934rnzcSgbJ5JzaT/E
 CVGJwZXdsblGZlIi3x0xeb7jOCwZFA0J8W0mHCK24g1+LEMZatCZtyjQHvhHP22bG8Jg
 BYKA==
X-Gm-Message-State: AB4q+uGe0/TT9y2ik5hSREffeyd5eWfkbZSY/9ChwUFVQeN4iun6j+FV
 l0PKFOG52PaBVvKFglj75VdEivKRc9FlJ6H61KWufu56UV+ODjaRz0BfQtK6jzELSBSX20xByvX
 ZXQAYCl5XVCd/3kexDKF7yE0osrJdhOfggbwJpS0MJI0arkG/VYSgmss1Q0bKR/B2/3/3FLQ=
X-Gm-Gg: AZFdTZej5ZDj6deP6xAKoe6MH11+XlSFidfK5w61m/BmzEIClCxWyGMDnCApQzRXXpy
 N4B7yhuiM5LW5XSaQnHPYvaL8dxP/JgYLtiOJ4QGvDtTEYRFJXnX7p7LWWJ42Sf7IDRzKArNUs7
 Pjssp20+IHkLAuvh9HvywZtxQtlGzZKIc0enqBAWnb9QYiCQOTQx309nEZYNwfILNA/YRoBPgug
 aAUbery5YZUyfi2XLh6jYw7vlQ/I2/OMJNoZr9CnpkTq0Vi6OxAMJekHTz4q8yYWgRpY3uC5ZIo
 fPFrvDpp8unH/eG80/WMQUGzfhvY9F9hAGrfkplyt732wGCEhpo+H9TNMpSrI8Xhjhh4mENoZ2+
 /h5TNhCkPzpyE6iyUxGoiLnfSe3OJehDo4dS89H6LFMC2/tel8qQis6DKm7kNNNDZ+EXXn00w9/
 9gleUxbVNTBA2x6QdjVPdCdPxxsJRwwtQIVNa/V8uXBhs=
X-Received: by 2002:a05:6000:1786:b0:4a4:f86e:d90 with SMTP id
 ffacd0b85a97d-4d1ecfcc876mr29366144f8f.52.1796740051671; 
 Tue, 08 Dec 2026 06:27:31 -0800 (PST)
X-Received: by 2002:a05:6000:1786:b0:4a4:f86e:d90 with SMTP id
 ffacd0b85a97d-4d1ecfcc876mr29366095f8f.52.1796740051174; 
 Tue, 08 Dec 2026 06:27:31 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it.
 [82.192.128.231]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e021sm31063257f8f.50.2026.12.08.06.27.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 06:27:30 -0800 (PST)
Message-ID: <17e30043-cb98-40cc-a41e-fa01c302c338@redhat.com>
Date: Tue, 8 Dec 2026 15:27:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org,
 willemb@google.com, jiri@resnulli.us
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 donald.hunter@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 Petr Oros <poros@redhat.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
 <253241ce-bf42-45d7-a84c-6b7ca3f8d0cc@intel.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <253241ce-bf42-45d7-a84c-6b7ca3f8d0cc@intel.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: oEhroPOekNqEgcONqx447LUzPweNhfPS3DpDPG3djXA_1796740052
X-Mimecast-Originator: redhat.com
Content-Language: en-US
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 13:53, Przemek Kitszel wrote:
> On 12/2/26 1:48 PM, Przemek Kitszel wrote:
>> These are fixes for problems that are already there upstream, found
>> while working on the XLVF series for ice and iavf (more than 16 queue
>> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
>> for net first.
> 
> summary of sashiko feedback:
> 
> ice patches - no/or pre-exisitnig only, please merge as-is
> 
> devlink patch - too many bytes allocated for same netns handles (8B),
> please let me know if you want v2 of this patch or its ok now
> (more precise allocation would result in more code ofc)

I don't think a repost is needed for sashiko's sake, but IMHO patch 1
and 3 should be moved to net-next at this point of the cycle.
Are there any functional dependency between 2/3 and the others?

>> Patch 1 fixes the queue count passed to the FW when ice moves VF queues
>> between ports of a bond: only the queues with a valid TEID are filled
>> in, but the command got the number of all of them. Reported by Sashiko
>> on XLVF v7.
>>
>> Patch 2 takes vf->cfg_lock while ice changes the MSI-X vector count of
>> a VF, which could race with a VF reset started by the PF and oops.
>> Reported by Petr on XLVF v7, XLVF also extends this path.
>>
>> Patch 3 makes the devlink dev messages fit any number of nested devlink
>> instances. ice already nests one for each subfunction in the devlink of
>> its PF, and XLVF will nest the VF devlinks there too.
>>
>> Known, not addressed here, as XLVF does not depend on them: the MSI-X
>> change remaps the vectors of the other inactive VFs without their
>> vf->cfg_lock, and its fallback to the old vector count, after a failed
>> VSI rebuild, can fail too.
> 
> sashiko has not bothered to read the last paragraph...
IIRC sashiko did not propagate the metadata from the cover-letter to
the individual patches review, at least up to a little time ago.
Guidance to sashiko should be provided on a per patch basis, after
the '---' separator.

/P

