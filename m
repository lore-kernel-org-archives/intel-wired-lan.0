Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD87606A33B
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 08:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mOq+qbWc;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIsl9Fnx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A85DA40A72;
	Wed,  9 Dec 2026 08:01:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ffnfs6fVXGGd; Wed,  9 Dec 2026 08:01:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 04175409F1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796803313;
	b=Bueb0WSjkD5WW1FJeo82UHCRhIUbHLF+bp9OA+XgJKAgnEnvq1Q7VnjJeU9AH/hTD590
	 setLbUV3MzDVpRl5ys1gl4G0dgWtgYz7LBvURWhNwD3ASzaZsyaAgDtaFDi4o7CmpdBK5
	 dN0rWL7pEA3sCXwXNJVE+iAOUFceO7yIf4SaWztGX/ZH7U31tMy5UXayjpZxgcWMNgLDH
	 MNoAKwuCZO8t+gRz3AJFQsDx48F/vkcVZI52peG6LaqUm4PGUHrYBNPdOWY0Ca+YTOH+Y
	 kcfHOeYXCTyJY5d+ebGHCNiTXQtyrtvovVAOAfsfuBjTUCXrt5FkqPST32P09R9xqEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796803313;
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
	bh=v/6RJD8US1qgwpF2v9NRbvKCk0hZhyiWLSrJSAdYIrc=;
	b=ARjwkq/64eLar8IlafQCQ4wQACjBAaKCHMxytRINN3/HsTCmX4p8UjS2605PULgizBJ8
	 qUYBmODKWTGelUDTRotXihFkAcK47tTGMI1kMKzpahQ3QiKwf/bK3IdnNJJkiKQO9YHKu
	 FNvzrtyCT2UmA+JvqwFg7BEOPruEd1MCoTBSuuituH0Dc5nYioChcXNxvsJYwaZOfvpiM
	 CGR14sObG6N4khHELTbVi2Tw+Q5u6iW5BSmipM8Zqsd3jGsYTyxGztKn570fB2dlaqQxg
	 chYvIL/BCdcE0pU+2eHyildzha3EXmQYpRIdGoRqKOhq9SzGjS6BPzOSTaUvt++WfZg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796803313;
	bh=v/6RJD8US1qgwpF2v9NRbvKCk0hZhyiWLSrJSAdYIrc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mOq+qbWc+Qr/qxeuHZC8sB4L+CPCjQfeFqWu3Oz5fm5KRn8SdhmjI+mYTxkTa2cS0
	 spcOzKYr/VegT7oUkMTswPyiO/EIaoG5dSMB6LZ8NZuZBi+TZUPqmFxnaL8KwFwOwh
	 rYDKP6LBIuT2l6GS0gIuSYl6KhBIQGG5E2fZho+igtynAsnWlvBUFEDIXLeMeCWbHP
	 X0p1q+fBxlhFYUX5+mXWRVr2uL4whgP+K8/tGsNWs5w6L6ISRv40bw3r+DlPe0lpkM
	 bPnAzlsIXuImumxAvLld1RV7zJ6y1DynQ1OR4UuMjSA1r6ZA03wQWKmvIbq8i58/yZ
	 xYLLA4FErRGwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04175409F1;
	Wed,  9 Dec 2026 08:01:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 67AD71C6
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:01:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4D50160879
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:01:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QKS9oAM2GCIp for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 08:01:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D1CF6084E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=pabeni@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIsl9Fnx
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6D1CF6084E
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796803308;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=v/6RJD8US1qgwpF2v9NRbvKCk0hZhyiWLSrJSAdYIrc=;
 b=OIsl9FnxveexRBVl+b3lttrMvsw5+oEYkfXpFP6hXgCE0KgW/HrxtNmQGwiiug4bbDTItr
 j473qyu66OwNGOCzGWHiEJadNewLsafi0vmzbFh1JkON7EXysa61WvFHPXNSeFa4FpJwgv
 SxX7WdDtxI4ZvqYM71PT6Ds3aHYdtro=
X-MC-Rep: binary re single
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-686-JpYLKJPYM5-CUM5K7FaDBw-1; Wed, 9 Dec 2026 08:01:46 +0000
X-MC-Unique: JpYLKJPYM5-CUM5K7FaDBw-1
X-Mimecast-MFC-AGG-ID: JpYLKJPYM5-CUM5K7FaDBw_1796803305
Received: by mail-ed1-f71.google.com with SMTP id
 4fb4d7f45d1cf-6b706aec674so417245a12.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 00:01:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796803305; x=1797408105;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v/6RJD8US1qgwpF2v9NRbvKCk0hZhyiWLSrJSAdYIrc=;
 b=KvphUsrS1a25eOCYE7zRuGozBopgL9wMTWE3IfnM2BNzLw/aLAyoJRbqY9OW42uB1C
 FICYl+gHdFTRcPfUngAJrKIOEEdKI4t2++c8EXzZvyvVdO+uvGKJi2mDzWgOwihozVEq
 cCvEXSZfr1zZzL9BR9XUahnri+B50XyAtRBV8wGUjIif5DkUkY/mGjpIFIUiAvBjodBv
 GiWOSsjP0niSiEs64/o/qFDvOtPlt1kvOhu1VlFDsa5T3a7zYEDYXXUVShVsKnE52kQ9
 JcrgO8m3S+yIltakoMrt1DVUF3hCHMJdwnRcoNhjt4XqGD/W6CRf96g2W/LPM49yAxky
 C/lA==
X-Gm-Message-State: AB4q+uENoZUeFLB7/+imN/4I4XMha1qRhNdyrVsZqpRtMoxJjPfNMT35
 Apg9nsK4AKpRcLbdB7sKoW2zR4uWfggxg2o/yRaw6rryufDT8SP8jF8wBWywj5Ia7az8DXZyN+U
 vmMnlthrOKP/a9HoDk49GcLpYKxhqeJvNbGtFrHvneU2tEjPzYTgvtEFFTmaJkR/KOHLKhdw=
X-Gm-Gg: AZFdTZdRyAzXU/D3GZHQM/snm8zFOplRQfzSXtANWJi7jfNXpjpbuSS/I/A2+1R+ZWd
 lcvVBNdg9KYzFaCUItiQn7D84J19Z6Wxde08RgkYsTl9ob1eIFrQFUIQZFygiKA4sxGco+cn0wr
 27u3HuO1+EVqU8nABchgeE2kJh33CXglEJr0rZ1gPDr0+qVy7BrqqO5kGFGDdmfyIvJ3JH2HERu
 C0qMuU3tTNcadsglC9m2gkTSk+Q5NEuZQShYvjLBQkgsdvOiLW8OpCcKyaK1ZXmTtQA2M1xAdqY
 ec30VP//resQ9QVFTtrmveliKNQNDXuAnlh0VhYn3zdeayttDGbizoebz1YjBgcz4fbGzUfcqeH
 6aqQeZY2jSUlXC6p9ObcNrPtEDUImuw0UxqZCOZSKkE+adhzT3CSPvm7EGSi5ovGZknzN8wIv3J
 D7X6weQ5HfnLblz1msLRNQE3etV6Y8HPetfN/Ib/YgTKU=
X-Received: by 2002:a05:6402:c9e3:b0:6bd:2fdd:4d0b with SMTP id
 4fb4d7f45d1cf-6be65fde917mr934249a12.42.1796803304980; 
 Wed, 09 Dec 2026 00:01:44 -0800 (PST)
X-Received: by 2002:a05:6402:c9e3:b0:6bd:2fdd:4d0b with SMTP id
 4fb4d7f45d1cf-6be65fde917mr934149a12.42.1796803304036; 
 Wed, 09 Dec 2026 00:01:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it.
 [82.192.128.231]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca713dsm4773308f8f.3.2026.12.09.00.01.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 00:01:43 -0800 (PST)
Message-ID: <c7c91238-f292-4fb0-a5d4-0e52f2e2290d@redhat.com>
Date: Wed, 9 Dec 2026 09:01:42 +0100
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
 <17e30043-cb98-40cc-a41e-fa01c302c338@redhat.com>
 <e3c74600-54f3-4b3b-afe1-75354636e78b@intel.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <e3c74600-54f3-4b3b-afe1-75354636e78b@intel.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: oiWeFfDKWVOzdHArDM5SdfYgEwXNIqL1tL8ilANfQLY_1796803305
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 19:02, Przemek Kitszel wrote:
> On 12/8/26 3:27 PM, Paolo Abeni wrote:
>> On 12/4/26 13:53, Przemek Kitszel wrote:
>>> On 12/2/26 1:48 PM, Przemek Kitszel wrote:
>>>> These are fixes for problems that are already there upstream, found
>>>> while working on the XLVF series for ice and iavf (more than 16 queue
>>>> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
>>>> for net first.
>>>
>>> summary of sashiko feedback:
>>>
>>> ice patches - no/or pre-exisitnig only, please merge as-is
>>>
>>> devlink patch - too many bytes allocated for same netns handles (8B),
>>> please let me know if you want v2 of this patch or its ok now
>>> (more precise allocation would result in more code ofc)
>>
>> I don't think a repost is needed for sashiko's sake, but IMHO patch 1
>> and 3 should be moved to net-next at this point of the cycle.
>> Are there any functional dependency between 2/3 and the others?
> 
> all three are independent between each other
> 
> note taken for "late in the cycle", apologies
> 
> would it work to merge into -next tree from this PR or should we resend?
We try to avoid re-submissions when possible. Sometimes I trip on tools
limits, but it looks like this one should be straight-forward. No need
to resubmit unless asked for.

Thanks,

Paolo

